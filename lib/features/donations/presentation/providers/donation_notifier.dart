import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/domain.dart';
import '../../domain/entities/donation_list_item.dart';
import '../../domain/usecases/get_donations.dart';
import '../../domain/usecases/get_donations_summary.dart';
import '../state/donation_state.dart';
import 'donation_providers.dart';
import 'donation_filter_mapping.dart';

final donationNotifierProvider =
    NotifierProvider<DonationNotifier, DonationState>(DonationNotifier.new);

final class DonationNotifier extends Notifier<DonationState> {
  static const int _pageSize = 20;

  @override
  DonationState build() => const DonationState();

  GetDonations get _getDonations => ref.read(getDonationsUseCaseProvider);
  GetDonationsSummary get _getSummary =>
      ref.read(getDonationsSummaryUseCaseProvider);

  Future<void> refresh() async {
    state = state.copyWith(
      phase: DonationPhase.loading,
      summaryPhase: DonationPhase.loading,
      clearError: true,
      page: 1,
    );

    final summaryResult = await _getSummary();
    final listResult = await _getDonations(
      GetDonationsParams(
        status: statusKindFrom(state.statusFilter),
        type: typeKindFrom(state.typeFilter),
        page: 1,
        pageSize: _pageSize,
      ),
    );

    final nextSummary = summaryResult.isSuccess
        ? summaryResult.valueOrNull
        : state.summary;

    if (listResult.isFailure) {
      state = state.copyWith(
        phase: DonationPhase.error,
        summaryPhase: DonationPhase.ready,
        summary: nextSummary,
        errorMessage: listResult.failureOrNull?.message,
        items: const [],
        hasMore: false,
      );
      return;
    }

    final page = listResult.valueOrNull!;
    state = state.copyWith(
      items: page.items,
      page: page.page,
      hasMore: _hasMoreFrom(page),
      phase: DonationPhase.ready,
      summaryPhase: DonationPhase.ready,
      summary: nextSummary,
    );
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.phase == DonationPhase.loading ||
        state.phase == DonationPhase.loadingMore) {
      return;
    }
    final nextPage = state.page + 1;
    state = state.copyWith(phase: DonationPhase.loadingMore);
    final result = await _getDonations(
      GetDonationsParams(
        status: statusKindFrom(state.statusFilter),
        type: typeKindFrom(state.typeFilter),
        page: nextPage,
        pageSize: _pageSize,
      ),
    );
    if (result.isFailure) {
      state = state.copyWith(phase: DonationPhase.ready);
      return;
    }
    final page = result.valueOrNull!;
    state = state.copyWith(
      items: [...state.items, ...page.items],
      page: page.page,
      hasMore: _hasMoreFrom(page),
      phase: DonationPhase.ready,
    );
  }

  Future<void> applyFilters({
    required DonationStatusFilter status,
    required DonationTypeFilter type,
  }) async {
    if (status == state.statusFilter && type == state.typeFilter) {
      return;
    }
    state = state.copyWith(statusFilter: status, typeFilter: type);
    await refresh();
  }

  bool _hasMoreFrom(PageResult<DonationListItem> p) {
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
