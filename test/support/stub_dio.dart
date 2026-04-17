import 'package:dio/dio.dart';

/// Test-only HTTP stubs for [Dio] so repositories and OpenAPI clients never hit the network.
///
/// Add rules in order; the first matching [StubHttpRule] wins.
Dio createStubDio({
  String baseUrl = 'http://127.0.0.1',
  required List<StubHttpRule> rules,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 1),
      receiveTimeout: const Duration(seconds: 1),
    ),
  );
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        for (final r in rules) {
          if (r.matches(options)) {
            return handler.resolve(
              Response<dynamic>(
                requestOptions: options,
                statusCode: r.statusCode,
                data: r.responseData,
              ),
            );
          }
        }
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.unknown,
            error: 'No stub for ${options.method} ${options.uri}',
          ),
        );
      },
    ),
  );
  return dio;
}

/// Describes one stubbed response for a request.
final class StubHttpRule {
  StubHttpRule({
    required this.method,
    required this.pathEquals,
    required this.responseData,
    this.statusCode = 200,
  }) : pathPrefix = null;

  StubHttpRule.deletePrefix({
    required String pathPrefix,
    this.statusCode = 204,
  }) : method = 'DELETE',
       pathEquals = null,
       pathPrefix = pathPrefix,
       responseData = null;

  final String method;
  final String? pathEquals;
  final String? pathPrefix;
  final Object? responseData;
  final int statusCode;

  bool matches(RequestOptions o) {
    if (o.method.toUpperCase() != method.toUpperCase()) {
      return false;
    }
    final p = o.uri.path;
    if (pathEquals != null) {
      return p == pathEquals;
    }
    if (pathPrefix != null) {
      return p.startsWith(pathPrefix!);
    }
    return false;
  }
}
