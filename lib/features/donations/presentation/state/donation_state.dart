import '../../domain/entities/donation_list_item.dart';
import '../../domain/entities/donations_summary.dart';

enum DonationPhase { idle, loading, loadingMore, ready, error }

enum DonationStatusFilter { all, pending, verified, rejected }

enum DonationTypeFilter { all, cash, inKind }

final class DonationState {
  const DonationState({
    this.items = const [],
    this.summary,
    this.page = 1,
    this.hasMore = true,
    this.phase = DonationPhase.idle,
    this.summaryPhase = DonationPhase.idle,
    this.errorMessage,
    this.statusFilter = DonationStatusFilter.all,
    this.typeFilter = DonationTypeFilter.all,
  });

  final List<DonationListItem> items;
  final DonationsSummary? summary;
  final int page;
  final bool hasMore;
  final DonationPhase phase;
  final DonationPhase summaryPhase;
  final String? errorMessage;
  final DonationStatusFilter statusFilter;
  final DonationTypeFilter typeFilter;

  bool get isLoading => phase == DonationPhase.loading;
  bool get isLoadingMore => phase == DonationPhase.loadingMore;
  bool get isSummaryLoading => summaryPhase == DonationPhase.loading;

  DonationState copyWith({
    List<DonationListItem>? items,
    DonationsSummary? summary,
    bool clearSummary = false,
    int? page,
    bool? hasMore,
    DonationPhase? phase,
    DonationPhase? summaryPhase,
    String? errorMessage,
    bool clearError = false,
    DonationStatusFilter? statusFilter,
    DonationTypeFilter? typeFilter,
  }) {
    return DonationState(
      items: items ?? this.items,
      summary: clearSummary ? null : (summary ?? this.summary),
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      phase: phase ?? this.phase,
      summaryPhase: summaryPhase ?? this.summaryPhase,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      statusFilter: statusFilter ?? this.statusFilter,
      typeFilter: typeFilter ?? this.typeFilter,
    );
  }
}
