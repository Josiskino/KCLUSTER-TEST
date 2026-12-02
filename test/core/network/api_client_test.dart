import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/core/network/api_client.dart';
import 'package:kcluster/core/network/api_result.dart';

void main() {
  test('parses data and pagination metadata from an API response', () async {
    final dio = Dio();
    addTearDown(dio.close);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) => handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {
              'success': true,
              'data': ['result'],
              'meta': {'page': 2},
            },
          ),
        ),
      ),
    );

    final result = await ApiClient(dio).requestWithMeta(
      method: HttpMethod.get,
      path: '/items',
      parse: (data, meta) => ((data as List).single, meta['page']),
    );

    expect((result as ApiSuccess).data, ('result', 2));
  });

  test('returns an API error for a malformed successful response', () async {
    final dio = Dio();
    addTearDown(dio.close);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) => handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'data': 'wrong type'},
          ),
        ),
      ),
    );

    final result = await ApiClient(dio).request<int>(
      method: HttpMethod.get,
      path: '/items',
      parse: (data) => data as int,
    );

    expect(result, isA<ApiError<int>>());
  });
}
