import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/core/abstract/base_repository.dart';
import 'package:kcluster/core/abstract/failure.dart';
import 'package:kcluster/core/cache/cache_policy.dart';
import 'package:kcluster/core/cache/cache_store.dart';
import 'package:kcluster/core/network/api_result.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class TestRepository extends BaseRepository {
  const TestRepository();
}

void main() {
  const repository = TestRepository();
  final now = DateTime.utc(2026, 12, 2);

  test('maps field validation and preserves a business error code', () async {
    const message = 'Invalid input';
    final validation = await repository.execute(
      () async => const ApiError<int>(
        message: message,
        statusCode: 422,
        fieldErrors: {
          'name': ['Required'],
        },
      ),
    );
    final business = await repository.execute(
      () async => const ApiError<int>(
        message: message,
        statusCode: 422,
        code: 'BUSINESS_RULE',
      ),
    );

    expect(validation.getLeft().toNullable(), isA<ValidationFailure>());
    expect(
      business.getLeft().toNullable(),
      isA<ServerFailure>().having(
        (failure) => failure.code,
        'code',
        'BUSINESS_RULE',
      ),
    );
  });

  test('serves a cached null without fetching again while fresh', () async {
    SharedPreferences.setMockInitialValues({});
    final cache = SharedPreferencesCacheStore(
      await SharedPreferences.getInstance(),
      now: () => now,
    );
    await cache.write('nullable', null);

    final result = await repository.cached<String?>(
      cache: cache,
      key: 'nullable',
      ttl: const Duration(minutes: 5),
      policy: CachePolicy.cacheFirst,
      now: () => now,
      fetch: () async => throw StateError('Unexpected network request'),
      toJson: (value) => value,
      fromJson: (json) => json as String?,
    );

    expect(result.isRight(), isTrue);
    expect(result.getRight().toNullable(), isNull);
  });

  test('uses stale cache on connection failure until maximum age', () async {
    SharedPreferences.setMockInitialValues({});
    var clock = now;
    final cache = SharedPreferencesCacheStore(
      await SharedPreferences.getInstance(),
      maxAge: const Duration(hours: 2),
      now: () => clock,
    );
    await cache.write('value', 'cached');

    Future<String> load() async {
      final result = await repository.cached<String>(
        cache: cache,
        key: 'value',
        ttl: const Duration(minutes: 5),
        policy: CachePolicy.cacheFirst,
        now: () => clock,
        fetch: () async =>
            const ApiError<String>(message: 'Offline', isNetworkError: true),
        toJson: (value) => value,
        fromJson: (json) => json as String,
      );
      return result.match((failure) => failure.message, (value) => value);
    }

    clock = now.add(const Duration(hours: 1));
    expect(await load(), 'cached');
    clock = now.add(const Duration(hours: 2));
    expect(await load(), 'Offline');
    expect(await cache.read('value'), isNull);
  });
}
