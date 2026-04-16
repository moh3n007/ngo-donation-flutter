import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_environment.dart';
import '../network/auth_token_refresher.dart';
import '../network/client/ngo_api_client.dart';
import '../network/dev_http_logging.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/interceptors/refresh_token_interceptor.dart';
import '../storage/secure_token_storage.dart';

/// Single source of compile-time [AppEnvironment] for the app.
final environmentProvider = Provider<AppEnvironment>((ref) {
  return AppEnvironment.fromDefine();
});

/// Secure token persistence (access + refresh + optional expiries).
final secureTokenStorageProvider = Provider<SecureTokenStorage>((ref) {
  return SecureTokenStorage();
});

/// Plain [Dio] for refresh calls only — no auth/refresh interceptors (avoids cycles).
final refreshDioProvider = Provider<Dio>((ref) {
  final env = ref.watch(environmentProvider);
  return Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
});

final authTokenRefresherProvider = Provider<AuthTokenRefresher>((ref) {
  return AuthTokenRefresher(
    refreshDio: ref.watch(refreshDioProvider),
    tokenStorage: ref.watch(secureTokenStorageProvider),
  );
});

/// Shared HTTP client: dev logging, Bearer attachment, 401 → refresh + single retry.
final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(environmentProvider);
  final tokenStorage = ref.watch(secureTokenStorageProvider);
  final refresher = ref.watch(authTokenRefresherProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  if (env.enableHttpLogging) {
    attachDevHttpLogging(dio);
  }

  dio.interceptors.add(AuthInterceptor(tokenStorage));
  dio.interceptors.add(RefreshTokenInterceptor(dio: dio, refresher: refresher));

  return dio;
});

/// OpenAPI-backed HTTP APIs using the shared [dioProvider] instance.
final ngoApiClientProvider = Provider<NgoApiClient>((ref) {
  return NgoApiClient(ref.watch(dioProvider));
});
