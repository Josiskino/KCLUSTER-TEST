import 'package:dio/dio.dart';

import 'api_result.dart';

typedef DataParser<T> = T Function(Object? data);
typedef PagedParser<T> = T Function(Object? data, Map<String, dynamic> meta);

enum HttpMethod { get, post, put, patch, delete }

/// Adapts the shared API envelope for data sources.
final class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<ApiResult<T>> request<T>({
    required HttpMethod method,
    required String path,
    required DataParser<T> parse,
    Object? body,
    Map<String, dynamic>? query,
  }) => requestWithMeta(
    method: method,
    path: path,
    parse: (data, _) => parse(data),
    body: body,
    query: query,
  );

  Future<ApiResult<T>> requestWithMeta<T>({
    required HttpMethod method,
    required String path,
    required PagedParser<T> parse,
    Object? body,
    Map<String, dynamic>? query,
  }) async {
    try {
      final response = await _dio.request<Object?>(
        path,
        data: body,
        queryParameters: query,
        options: Options(method: method.name.toUpperCase()),
      );
      final bodyMap = _asMap(response.data);
      if (bodyMap['success'] == false) return _responseError(response);

      return ApiSuccess(
        data: parse(bodyMap['data'], _asMap(bodyMap['meta'])),
        message: _asText(bodyMap['message']) ?? '',
      );
    } on DioException catch (error) {
      final response = error.response;
      if (response != null) return _responseError(response);

      final lostConnection = switch (error.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionError => true,
        _ => false,
      };
      return ApiError(
        message: lostConnection
            ? 'Unable to connect. Check your connection and try again.'
            : 'Unable to complete the request.',
        isNetworkError: lostConnection,
      );
    } on FormatException {
      return const ApiError(message: 'Invalid server response.');
    } on TypeError {
      return const ApiError(message: 'Invalid server response.');
    }
  }

  static ApiError<T> _responseError<T>(Response<Object?> response) {
    final body = _asMap(response.data);
    final errors = _asMap(body['errors']);
    return ApiError(
      message: _asText(body['message']) ?? 'The server rejected the request.',
      statusCode: response.statusCode,
      code: _asText(errors['code']),
      fieldErrors: {
        for (final MapEntry(:key, :value) in errors.entries)
          if (value is List) key: value.whereType<String>().toList(),
      },
    );
  }

  static String? _asText(Object? value) => value is String ? value : null;

  static Map<String, dynamic> _asMap(Object? value) =>
      value is Map<String, dynamic> ? value : const {};
}
