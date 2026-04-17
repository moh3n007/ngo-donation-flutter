import '../../../../core/domain/domain.dart';
import '../entities/inventory_item.dart';
import '../entities/inventory_list_sort.dart';

abstract interface class InventoryRepository {
  Future<AppResult<PageResult<InventoryItem>>> getInventoryItems({
    String? search,
    String? category,
    InventoryListSort sort,
    required int page,
    required int pageSize,
  });

  Future<AppResult<InventoryItem>> getInventoryItem(int id);
}
