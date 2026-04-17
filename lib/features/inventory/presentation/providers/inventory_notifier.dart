import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/domain.dart';
import '../../domain/entities/inventory_item.dart';
import '../../domain/entities/inventory_list_sort.dart';
import '../../domain/usecases/get_inventory_items.dart';
import 'inventory_providers.dart';
import '../state/inventory_state.dart';

final inventoryNotifierProvider =
    NotifierProvider<InventoryNotifier, InventoryState>(InventoryNotifier.new);

final class InventoryNotifier extends Notifier<InventoryState> {
  static const int _pageSize = 20;

  @override
  InventoryState build() => const InventoryState();

  GetInventoryItems get _getItems => ref.read(getInventoryItemsUseCaseProvider);

  Future<void> refresh() async {
    state = state.copyWith(
      phase: InventoryPhase.loading,
      clearError: true,
      page: 1,
    );
    final result = await _getItems(
      GetInventoryItemsParams(
        search: state.searchQuery.isEmpty ? null : state.searchQuery,
        category: state.categoryQuery.isEmpty ? null : state.categoryQuery,
        sort: state.sort,
        page: 1,
        pageSize: _pageSize,
      ),
    );
    if (result.isFailure) {
      state = state.copyWith(
        phase: InventoryPhase.error,
        errorMessage: result.failureOrNull?.message,
        items: const [],
        hasMore: false,
      );
      return;
    }
    final page = result.valueOrNull!;
    state = state.copyWith(
      items: page.items,
      page: page.page,
      hasMore: _hasMoreFrom(page),
      phase: InventoryPhase.ready,
    );
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.phase == InventoryPhase.loading ||
        state.phase == InventoryPhase.loadingMore) {
      return;
    }
    final nextPage = state.page + 1;
    state = state.copyWith(phase: InventoryPhase.loadingMore);
    final result = await _getItems(
      GetInventoryItemsParams(
        search: state.searchQuery.isEmpty ? null : state.searchQuery,
        category: state.categoryQuery.isEmpty ? null : state.categoryQuery,
        sort: state.sort,
        page: nextPage,
        pageSize: _pageSize,
      ),
    );
    if (result.isFailure) {
      state = state.copyWith(phase: InventoryPhase.ready);
      return;
    }
    final page = result.valueOrNull!;
    state = state.copyWith(
      items: [...state.items, ...page.items],
      page: page.page,
      hasMore: _hasMoreFrom(page),
      phase: InventoryPhase.ready,
    );
  }

  Future<void> applySearch(String raw) async {
    final q = raw.trim();
    if (q == state.searchQuery) {
      return;
    }
    state = state.copyWith(searchQuery: q);
    await refresh();
  }

  Future<void> applyCategory(String raw) async {
    final q = raw.trim();
    if (q == state.categoryQuery) {
      return;
    }
    state = state.copyWith(categoryQuery: q);
    await refresh();
  }

  Future<void> applySort(InventoryListSort sort) async {
    if (sort == state.sort) {
      return;
    }
    state = state.copyWith(sort: sort);
    await refresh();
  }

  bool _hasMoreFrom(PageResult<InventoryItem> p) {
    final tp = p.totalPages;
    if (tp != null) {
      return p.page < tp;
    }
    final tc = p.totalCount;
    if (tc != null) {
      final loaded = (p.page - 1) * p.pageSize + p.items.length;
      return loaded < tc;
    }
    return p.items.length >= p.pageSize;
  }
}
