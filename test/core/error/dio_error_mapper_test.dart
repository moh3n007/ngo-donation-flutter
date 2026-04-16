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
}
