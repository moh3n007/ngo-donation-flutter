import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_environment.dart';

/// Single source of compile-time [AppEnvironment] for the app.
final environmentProvider = Provider<AppEnvironment>((ref) {
  return AppEnvironment.fromDefine();
});

/// Shared HTTP client; interceptors (auth, refresh, logging) attach in a later phase.
final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(environmentProvider);
  return Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
});
