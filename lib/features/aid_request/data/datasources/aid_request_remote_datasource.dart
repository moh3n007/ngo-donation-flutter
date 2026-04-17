import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/network/base_api_service.dart';

final aidRequestRemoteDataSourceProvider = Provider<AidRequestRemoteDataSource>(
  (ref) {
    return AidRequestRemoteDataSource(ref.watch(ngoApiClientProvider));
  },
);

final class AidRequestRemoteDataSource extends BaseApiService {
  AidRequestRemoteDataSource(super.client);

  Future<AidRequestDonorListItemDtoPagedResultDto> fetchPage({
    AidRequestStatus? status,
    String? search,
    required int page,
    required int pageSize,
  }) {
    return invokeData(
      () => client.aidRequest.apiAidRequestGet(
        status: status,
        search: search,
        page: page,
        pageSize: pageSize,
      ),
    );
  }
}
