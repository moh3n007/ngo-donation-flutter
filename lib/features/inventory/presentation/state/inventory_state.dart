import '../../domain/entities/inventory_item.dart';
import '../../domain/entities/inventory_list_sort.dart';

enum InventoryPhase { idle, loading, loadingMore, ready, error }

final class InventoryState {
  const InventoryState({
    this.items = const [],
    this.searchQuery = '',
    this.categoryQuery = '',
    this.sort = InventoryListSort.relevance,
    this.page = 1,
    this.hasMore = true,
    this.phase = InventoryPhase.idle,
    this.errorMessage,
  });

  final List<InventoryItem> items;
  final String searchQuery;
  final String categoryQuery;
  final InventoryListSort sort;
  final int page;
  final bool hasMore;
  final InventoryPhase phase;
  final String? errorMessage;

  bool get isLoading => phase == InventoryPhase.loading;
  bool get isLoadingMore => phase == InventoryPhase.loadingMore;

  InventoryState copyWith({
    List<InventoryItem>? items,
    String? searchQuery,
    String? categoryQuery,
    InventoryListSort? sort,
    int? page,
    bool? hasMore,
    InventoryPhase? phase,
    String? errorMessage,
    bool clearError = false,
  }) {
    return InventoryState(
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      categoryQuery: categoryQuery ?? this.categoryQuery,
      sort: sort ?? this.sort,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      phase: phase ?? this.phase,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
