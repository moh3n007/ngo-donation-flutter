import '../../domain/entities/inventory_list_sort.dart';

/// Maps [InventoryListSort] to OpenAPI query strings (`SortBy`, `SortDirection`).
///
/// If the backend uses different tokens, update here and document in
/// `docs/enum-mapping.md`.
final class InventorySortApiMapper {
  const InventorySortApiMapper();

  /// Returns `(sortBy, sortDirection)` for [apiInventoryGet]; both null means default.
  (String?, String?) toQueryPair(InventoryListSort sort) {
    switch (sort) {
      case InventoryListSort.relevance:
        return (null, null);
      case InventoryListSort.nameAsc:
        return ('itemName', 'asc');
      case InventoryListSort.nameDesc:
        return ('itemName', 'desc');
      case InventoryListSort.categoryAsc:
        return ('category', 'asc');
      case InventoryListSort.categoryDesc:
        return ('category', 'desc');
    }
  }
}
