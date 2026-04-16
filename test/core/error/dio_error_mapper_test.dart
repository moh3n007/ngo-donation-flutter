import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/error/dio_error_mapper.dart';
import 'package:ngo_donation_app/core/error/failure.dart';

void main() {
  test('connection error maps to NetworkFailure', () {
    final e = DioException(
      requestOptions: RequestOptions(path: '/'),
      type: DioExceptionType.connectionError,
    );
    expect(mapDioException(e), isA<NetworkFailure>());
  });

  test('connection refused includes configuration hint', () {
    final e = DioException(
      requestOptions: RequestOptions(path: '/'),
      message: 'Connection refused',
      type: DioExceptionType.connectionError,
    );
    final f = mapDioException(e) as NetworkFailure;
    expect(f.message, contains('10.0.2.2'));
    expect(f.message, contains('API_BASE_URL'));
  });

  test('401 maps to UnauthorizedFailure', () {
    final e = DioException(
      requestOptions: RequestOptions(path: '/'),
      response: Response(
        requestOptions: RequestOptions(path: '/'),
        statusCode: 401,
      ),
      type: DioExceptionType.badResponse,
    );
    expect(mapDioException(e), isA<UnauthorizedFailure>());
  });

  test('401 JSON body with message maps to UnauthorizedFailure with that message', () {
    final e = DioException(
      requestOptions: RequestOptions(path: '/'),
      response: Response(
        requestOptions: RequestOptions(path: '/'),
        statusCode: 401,
        data: <String, dynamic>{
          'message': 'Invalid email or password.',
        },
      ),
      type: DioExceptionType.badResponse,
      message: 'This exception was thrown because the response has a status code of 401',
    );
    final failure = mapDioException(e) as UnauthorizedFailure;
    expect(failure.message, 'Invalid email or password.');
  });

  test('503 maps to ServerFailure', () {
    final e = DioException(
      requestOptions: RequestOptions(path: '/'),
      response: Response(
        requestOptions: RequestOptions(path: '/'),
        statusCode: 503,
      ),
      type: DioExceptionType.badResponse,
    );
    expect(mapDioException(e), isA<ServerFailure>());
  });

  test('ProblemDetails JSON body maps title and detail into message', () {
    final e = DioException(
      requestOptions: RequestOptions(path: '/'),
      response: Response(
        requestOptions: RequestOptions(path: '/'),
        statusCode: 400,
        data: <String, dynamic>{
          'title': 'Validation',
          'detail': 'Invalid email',
          'status': 400,
        },
      ),
      type: DioExceptionType.badResponse,
    );
    final failure = mapDioException(e);
    expect(failure, isA<ClientFailure>());
    expect(failure.message, 'Validation: Invalid email');
  });
}
