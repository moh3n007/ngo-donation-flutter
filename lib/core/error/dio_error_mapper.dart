import 'package:dio/dio.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart' show ProblemDetails;

import 'failure.dart';
import 'problem_details_parser.dart';

/// Maps [DioException] to [Failure], including [ProblemDetails] when the API
/// returns an RFC 7807-style JSON body.
Failure mapDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return NetworkFailure(message: _networkFailureMessage(exception.message));
    case DioExceptionType.badCertificate:
      return NetworkFailure(message: exception.message);
    case DioExceptionType.cancel:
      return UnknownFailure(message: exception.message);
    case DioExceptionType.badResponse:
      return _fromBadResponse(exception);
    case DioExceptionType.unknown:
      final err = exception.error;
      if (err != null) {
        return UnknownFailure(message: err.toString());
      }
      return UnknownFailure(message: exception.message);
  }
}

Failure _fromBadResponse(DioException exception) {
  final response = exception.response;
  final pd = tryParseProblemDetails(response);
  final status = pd?.status ?? response?.statusCode;
  final message = tryParseApiErrorUserMessage(response) ??
      _messageFromProblemOrFallback(pd, exception);

  if (status == 401) {
    return UnauthorizedFailure(message: message);
  }
  if (status != null && status >= 500) {
    return ServerFailure(message: message, statusCode: status);
  }
  if (status != null && status >= 400) {
    return ClientFailure(message: message, statusCode: status);
  }
  return UnknownFailure(message: message);
}

String _networkFailureMessage(String? dioMessage) {
  final raw = dioMessage?.trim();
  final base = (raw == null || raw.isEmpty) ? 'Network error' : raw;
  final lower = base.toLowerCase();
  if (lower.contains('connection refused') ||
      lower.contains('failed host lookup') ||
      lower.contains('network is unreachable')) {
    return '$base\n\n'
        'No server accepted the connection. Start the API (or fix the URL). '
        'Use --dart-define=API_BASE_URL=https://host:port matching your backend. '
        'From the Android emulator, use http://10.0.2.2:PORT instead of localhost.';
  }
  return base;
}

String? _messageFromProblemOrFallback(
  ProblemDetails? pd,
  DioException exception,
) {
  if (pd != null) {
    final title = pd.title;
    final detail = pd.detail;
    if (title != null && title.isNotEmpty) {
      if (detail != null && detail.isNotEmpty) {
        return '$title: $detail';
      }
      return title;
    }
    if (detail != null && detail.isNotEmpty) {
      return detail;
    }
  }
  return exception.message;
}
