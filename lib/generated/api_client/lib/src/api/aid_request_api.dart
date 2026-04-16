//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:ngo_donation_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:ngo_donation_api/src/model/aid_request_donor_list_item_dto_paged_result_dto.dart';
import 'package:ngo_donation_api/src/model/aid_request_status.dart';
import 'package:ngo_donation_api/src/model/problem_details.dart';

class AidRequestApi {

  final Dio _dio;

  const AidRequestApi(this._dio);

  /// apiAidRequestGet
  /// 
  ///
  /// Parameters:
  /// * [status] 
  /// * [search] 
  /// * [page] 
  /// * [pageSize] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AidRequestDonorListItemDtoPagedResultDto] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AidRequestDonorListItemDtoPagedResultDto>> apiAidRequestGet({ 
    AidRequestStatus? status,
    String? search,
    int? page,
    int? pageSize,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/AidRequest';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (status != null) r'Status': status,
      if (search != null) r'Search': search,
      if (page != null) r'Page': page,
      if (pageSize != null) r'PageSize': pageSize,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AidRequestDonorListItemDtoPagedResultDto? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<AidRequestDonorListItemDtoPagedResultDto, AidRequestDonorListItemDtoPagedResultDto>(rawData, 'AidRequestDonorListItemDtoPagedResultDto', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AidRequestDonorListItemDtoPagedResultDto>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
