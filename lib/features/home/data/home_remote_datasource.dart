import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../core/data/donation_list_page_parsed.dart';
import '../../../core/data/donor_donations_summary_parsed.dart';
import '../../../core/di/providers.dart';
import '../../../core/error/dio_error_mapper.dart';
import '../../../core/network/base_api_service.dart';

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  return HomeRemoteDataSource(
    ref.watch(ngoApiClientProvider),
    ref.watch(dioProvider),
  );
});

final class HomeRemoteDataSource extends BaseApiService {
  HomeRemoteDataSource(super.client, this._dio);

  final Dio _dio;

  /// Uses raw JSON so `cash.currency` can be `"TL"` / `"TRY"` (not only enum `1`).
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

  Future<NotificationDtoPagedResultDto> fetchNotifications({
    int page = 1,
    int pageSize = 8,
  }) {
    return invokeData(
      () => client.notifications.apiNotificationsGet(
        page: page,
        pageSize: pageSize,
      ),
    );
  }

  /// PATCH `/api/Notifications/{id}/read`
  Future<void> markNotificationAsRead(int id) async {
    try {
      await client.notifications.apiNotificationsIdReadPatch(id: id);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  /// Uses raw JSON so `currency` can be `"TL"` / `"TRY"` (not only enum `1`).
  Future<DonationListPageParsed> fetchDonationsPage({
    int page = 1,
    int pageSize = 6,
  }) async {
    try {
      final response = await _dio.get<Object>(
        '/api/Donation',
        queryParameters: <String, dynamic>{
          'Page': page,
          'PageSize': pageSize,
        },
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
}
