import 'package:dio/dio.dart';

import '../error/dio_error_mapper.dart';
import '../error/failure.dart';
import 'client/ngo_api_client.dart';

/// Shared base for **remote data sources** that call OpenAPI clients through
/// [NgoApiClient]. Repositories stay responsible for mapping [Failure] to
/// domain errors; this class centralizes unwrap + Dio error mapping.
base class BaseApiService {
  BaseApiService(this.client);

  final NgoApiClient client;

  /// Successful responses must include a body; otherwise [ClientFailure].
  Future<T> invokeData<T>(Future<Response<T>> Function() request) async {
    try {
      final response = await request();
      final data = response.data;
      if (data == null) {
        throw ClientFailure(
          message: 'Empty response body',
          statusCode: response.statusCode,
        );
      }
      return data;
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  /// For endpoints whose generated contract allows a null body.
  Future<T?> invokeDataOrNull<T>(
    Future<Response<T?>> Function() request,
  ) async {
    try {
      final response = await request();
      return response.data;
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
