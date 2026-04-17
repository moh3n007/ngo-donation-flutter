import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/data/donation_list_page_parsed.dart';
import '../../../../core/data/donor_donations_summary_parsed.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/error/dio_error_mapper.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/base_api_service.dart';
import '../parsers/donation_detail_parsed.dart';

final donationRemoteDataSourceProvider = Provider<DonationRemoteDataSource>((
  ref,
) {
  return DonationRemoteDataSource(
    ref.watch(ngoApiClientProvider),
    ref.watch(dioProvider),
  );
});

final class DonationRemoteDataSource extends BaseApiService {
  DonationRemoteDataSource(super.client, this._dio);

  final Dio _dio;

  /// Backend expects a currency code string; replace when user-selectable currency exists.
  static const String _cashCurrencyCode = 'TL';

  Future<DonationListPageParsed> fetchDonationsPage({
    int? status,
    int? type,
    required int page,
    required int pageSize,
  }) async {
    try {
      final query = <String, dynamic>{
        'Page': page,
        'PageSize': pageSize,
        if (status != null) 'Status': status,
        if (type != null) 'Type': type,
      };
      final response = await _dio.get<Object>(
        '/api/Donation',
        queryParameters: query,
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return DonationListPageParsed.fromJson(data);
      }
      if (data is Map) {
        return DonationListPageParsed.fromJson(
          Map<String, dynamic>.from(data),
        );
      }
      return DonationListPageParsed(items: [], totalCount: 0);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<DonorDonationsSummaryParsed?> fetchDonationsSummary() async {
    try {
      final response = await _dio.get<Object>('/api/Donor/me/donations-summary');
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return DonorDonationsSummaryParsed.fromJson(data);
      }
      if (data is Map) {
        return DonorDonationsSummaryParsed.fromJson(
          Map<String, dynamic>.from(data),
        );
      }
      return null;
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<DonationDetailParsed> fetchDonationDetail(int id) async {
    try {
      final response = await _dio.get<Object>('/api/Donation/$id');
      final data = response.data;
      Map<String, dynamic>? map;
      if (data is Map<String, dynamic>) {
        map = data;
      } else if (data is Map) {
        map = Map<String, dynamic>.from(data);
      }
      final parsed = map == null ? null : DonationDetailParsed.fromJson(map);
      if (parsed == null) {
        throw ClientFailure(message: 'Invalid donation response', statusCode: response.statusCode);
      }
      return parsed;
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  /// Cash donations require [currency] as a code string (e.g. `"TL"`). The
  /// OpenAPI-generated enum serializes as an integer; the backend expects a name.
  Future<DonationResponseDto> createDonation(CreateDonationRequestDto body) async {
    try {
      final data = Map<String, dynamic>.from(body.toJson());
      if (body.amount != null) {
        data['currency'] = _cashCurrencyCode;
      }
      final response = await _dio.post<Object>(
        '/api/Donation',
        data: data,
        options: Options(contentType: 'application/json'),
      );
      final raw = response.data;
      Map<String, dynamic>? map;
      if (raw is Map<String, dynamic>) {
        map = raw;
      } else if (raw is Map) {
        map = Map<String, dynamic>.from(raw);
      }
      if (map == null) {
        throw ClientFailure(
          message: 'Invalid donation create response',
          statusCode: response.statusCode,
        );
      }
      return DonationResponseDto.fromJson(
        _normalizeDonationResponseJsonForGeneratedDto(map),
      );
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  /// [DonationResponseDto] JSON uses int for [DonationCurrency]; the API may return
  /// a string code (e.g. `"TL"`) after creating a cash donation.
  static Map<String, dynamic> _normalizeDonationResponseJsonForGeneratedDto(
    Map<String, dynamic> raw,
  ) {
    final out = Map<String, dynamic>.from(raw);
    final Object? c = out['currency'];
    if (c is String) {
      out['currency'] = switch (c.toUpperCase()) {
        'TL' || 'TRY' => 1,
        _ => null,
      };
    }
    return out;
  }

  Future<void> deleteDonation(int id) async {
    try {
      await client.donation.apiDonationIdDelete(id: id);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
