import 'package:fpdart/fpdart.dart';

import '../cache/cache_policy.dart';
import '../cache/cache_store.dart';
import '../network/api_result.dart';
import 'failure.dart';

abstract class BaseRepository {
  const BaseRepository();

  Future<Either<Failure, T>> execute<T>(
    Future<ApiResult<T>> Function() action,
  ) async {
    try {
      return switch (await action()) {
        ApiSuccess<T>(:final data) => Right(data),
        ApiError<T> error => Left(failureFrom(error)),
      };
    } on Exception {
      return const Left(UnexpectedFailure());
    }
  }

  /// Cache entries past their freshness window can still be used offline.
  Future<Either<Failure, T>> cached<T>({
    required CacheStore cache,
    required String key,
    required Duration ttl,
    required CachePolicy policy,
    required Future<ApiResult<T>> Function() fetch,
    required Object? Function(T value) toJson,
    required T Function(Object? json) fromJson,
    DateTime Function() now = DateTime.now,
  }) async {
    final entry = await cache.read(key);
    Option<T> stored = const None();
    if (entry != null) {
      try {
        stored = Some(fromJson(entry.data));
      } on FormatException {
        // The cached representation may predate the current model.
      } on TypeError {
        // The cached representation may predate the current model.
      }
      if (policy == CachePolicy.cacheFirst && entry.isFresh(ttl, now())) {
        if (stored case Some(:final value)) return Right(value);
      }
    }

    final result = await execute(fetch);
    return result.match(
      (failure) async {
        if (failure is! NetworkFailure) return result;
        return stored.match(() => result, (value) => Right(value));
      },
      (value) async {
        try {
          await cache.write(key, toJson(value));
        } on Exception {
          // A successful network response is useful even if caching fails.
        }
        return result;
      },
    );
  }

  static Failure failureFrom(ApiError<Object?> error) {
    if (error.isNetworkError) return NetworkFailure(error.message);
    return switch (error.statusCode) {
      null => UnexpectedFailure(error.message),
      401 => AuthFailure(error.message, code: error.code),
      422 when error.code == null => ValidationFailure(
        error.message,
        fieldErrors: error.fieldErrors,
      ),
      final statusCode => ServerFailure(
        error.message,
        code: error.code,
        statusCode: statusCode,
      ),
    };
  }
}
