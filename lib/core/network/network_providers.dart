import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../storage/token_storage.dart';
import 'api_client.dart';

part 'network_providers.g.dart';

@Riverpod(keepAlive: true)
String apiBaseUrl(Ref ref) {
  const override = String.fromEnvironment('BASE_URL');
  if (override.isNotEmpty) return override;
  return dotenv.isInitialized ? dotenv.maybeGet('BASE_URL') ?? '' : '';
}

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final client = Dio(
    BaseOptions(
      baseUrl: ref.watch(apiBaseUrlProvider),
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: const {'Accept': 'application/json'},
    ),
  );
  ref.onDispose(client.close);
  return client;
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
TokenStorage tokenStorage(Ref ref) =>
    const SecureTokenStorage(FlutterSecureStorage());
