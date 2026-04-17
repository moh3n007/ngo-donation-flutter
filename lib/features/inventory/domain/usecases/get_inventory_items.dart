import '../../../../core/domain/domain.dart';
import '../entities/inventory_item.dart';
import '../entities/inventory_list_sort.dart';
import '../repositories/inventory_repository.dart';

final class GetInventoryItemsParams {
  const GetInventoryItemsParams({
    this.search,
    this.category,
    this.sort = InventoryListSort.relevance,
    required this.page,
    required this.pageSize,
  });

  final String? search;
  final String? category;
  final InventoryListSort sort;
  final int page;
  final int pageSize;
}

final class GetInventoryItems {
  const GetInventoryItems(this._repository);

  final InventoryRepository _repository;

  Future<AppResult<PageResult<InventoryItem>>> call(
    GetInventoryItemsParams params,
  ) {
    return _repository.getInventoryItems(
      search: params.search,
      category: params.category,
      sort: params.sort,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
