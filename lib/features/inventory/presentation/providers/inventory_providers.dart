import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/inventory_remote_datasource.dart';
import '../../data/mappers/inventory_mapper.dart';
import '../../data/mappers/inventory_sort_api_mapper.dart';
import '../../data/repositories/inventory_repository_impl.dart';
import '../../domain/repositories/inventory_repository.dart';
import '../../domain/usecases/get_inventory_details.dart';
import '../../domain/usecases/get_inventory_items.dart';

final inventoryMapperProvider = Provider<InventoryMapper>((ref) {
  return InventoryMapper();
});

final inventorySortApiMapperProvider = Provider<InventorySortApiMapper>((ref) {
  return const InventorySortApiMapper();
});

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  return InventoryRepositoryImpl(
    remote: ref.watch(inventoryRemoteDataSourceProvider),
    mapper: ref.watch(inventoryMapperProvider),
    sortMapper: ref.watch(inventorySortApiMapperProvider),
  );
});

final getInventoryItemsUseCaseProvider = Provider<GetInventoryItems>((ref) {
  return GetInventoryItems(ref.watch(inventoryRepositoryProvider));
});

final getInventoryDetailsUseCaseProvider = Provider<GetInventoryDetails>((ref) {
  return GetInventoryDetails(ref.watch(inventoryRepositoryProvider));
});
