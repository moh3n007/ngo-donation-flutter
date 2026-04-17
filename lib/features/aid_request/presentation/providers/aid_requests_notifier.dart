import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/domain.dart';
import '../../domain/entities/aid_request_list_item.dart';
import '../../domain/usecases/get_aid_requests.dart';
import 'aid_request_providers.dart';
import '../state/aid_requests_state.dart';

final aidRequestsNotifierProvider =
    NotifierProvider<AidRequestsNotifier, AidRequestsState>(
      AidRequestsNotifier.new,
    );

final class AidRequestsNotifier extends Notifier<AidRequestsState> {
  static const int _pageSize = 20;

  @override
  AidRequestsState build() => const AidRequestsState();

  GetAidRequests get _getAidRequests => ref.read(getAidRequestsUseCaseProvider);

  Future<void> refresh() async {
    state = state.copyWith(
      phase: AidRequestsPhase.loading,
      clearError: true,
      page: 1,
    );
    final result = await _getAidRequests(
      GetAidRequestsParams(
        search: state.searchQuery.isEmpty ? null : state.searchQuery,
        page: 1,
        pageSize: _pageSize,
      ),
    );
    if (result.isFailure) {
      state = state.copyWith(
        phase: AidRequestsPhase.error,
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
      phase: AidRequestsPhase.ready,
    );
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.phase == AidRequestsPhase.loading ||
        state.phase == AidRequestsPhase.loadingMore) {
      return;
    }
    final nextPage = state.page + 1;
    state = state.copyWith(phase: AidRequestsPhase.loadingMore);
    final result = await _getAidRequests(
      GetAidRequestsParams(
        search: state.searchQuery.isEmpty ? null : state.searchQuery,
        page: nextPage,
        pageSize: _pageSize,
      ),
    );
    if (result.isFailure) {
      state = state.copyWith(phase: AidRequestsPhase.ready);
      return;
    }
    final page = result.valueOrNull!;
    state = state.copyWith(
      items: [...state.items, ...page.items],
      page: page.page,
      hasMore: _hasMoreFrom(page),
      phase: AidRequestsPhase.ready,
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

  bool _hasMoreFrom(PageResult<AidRequestListItem> p) {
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
