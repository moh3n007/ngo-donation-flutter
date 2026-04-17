import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/network/base_api_service.dart';

final inventoryRemoteDataSourceProvider = Provider<InventoryRemoteDataSource>((
  ref,
) {
  return InventoryRemoteDataSource(ref.watch(ngoApiClientProvider));
});

final class InventoryRemoteDataSource extends BaseApiService {
  InventoryRemoteDataSource(super.client);

  Future<InventoryItemPublicDtoPagedResultDto> fetchPage({
    String? search,
    String? category,
    String? sortBy,
    String? sortDirection,
    required int page,
    required int pageSize,
  }) {
    return invokeData(
      () => client.inventory.apiInventoryGet(
        search: search,
        category: category,
        sortBy: sortBy,
        sortDirection: sortDirection,
        page: page,
        pageSize: pageSize,
      ),
    );
  }

  Future<InventoryItemPublicDto> fetchById(int id) {
    return invokeData(() => client.inventory.apiInventoryIdGet(id: id));
  }
}
