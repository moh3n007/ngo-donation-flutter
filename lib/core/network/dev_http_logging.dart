import 'dart:developer' as developer;

import 'package:dio/dio.dart';

/// Attaches Dio's [LogInterceptor] for troubleshooting. Call only when
/// [enableHttpLogging] is true (typically non-production).
void attachDevHttpLogging(Dio dio) {
  dio.interceptors.add(
    LogInterceptor(
      requestHeader: true,
      requestBody: true,
      responseHeader: false,
      responseBody: true,
      error: true,
      logPrint: (message) => developer.log(
        message.toString(),
        name: 'HttpClient',
      ),
    ),
  );
}
