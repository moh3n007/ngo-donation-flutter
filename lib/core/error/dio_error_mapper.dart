import 'package:dio/dio.dart';

import 'failure.dart';

/// Maps [DioException] to [Failure]. ProblemDetails parsing is added with the API layer.
Failure mapDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return NetworkFailure(message: exception.message);
    case DioExceptionType.badCertificate:
      return NetworkFailure(message: exception.message);
    case DioExceptionType.cancel:
      return UnknownFailure(message: exception.message);
    case DioExceptionType.badResponse:
      return _fromResponse(exception);
    case DioExceptionType.unknown:
      final err = exception.error;
      if (err != null) {
        return UnknownFailure(message: err.toString());
      }
      return UnknownFailure(message: exception.message);
  }
}

Failure _fromResponse(DioException exception) {
  final status = exception.response?.statusCode;
  if (status == 401) {
    return UnauthorizedFailure(message: exception.message);
  }
  if (status != null && status >= 500) {
    return ServerFailure(message: exception.message, statusCode: status);
  }
  if (status != null && status >= 400) {
    return ClientFailure(message: exception.message, statusCode: status);
  }
  return UnknownFailure(message: exception.message);
}
