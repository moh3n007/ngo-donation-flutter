import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_environment.dart';
import '../network/client/ngo_api_client.dart';
import '../network/dev_http_logging.dart';

/// Single source of compile-time [AppEnvironment] for the app.
final environmentProvider = Provider<AppEnvironment>((ref) {
  return AppEnvironment.fromDefine();
});

/// Shared HTTP client. Auth/refresh interceptors attach in phase 3; dev logging here.
final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(environmentProvider);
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
  return dio;
});

/// OpenAPI-backed HTTP APIs using the shared [dioProvider] instance.
final ngoApiClientProvider = Provider<NgoApiClient>((ref) {
  return NgoApiClient(ref.watch(dioProvider));
});
