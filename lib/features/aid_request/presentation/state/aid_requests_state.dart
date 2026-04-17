import '../../domain/entities/aid_request_list_item.dart';

enum AidRequestsPhase { idle, loading, loadingMore, ready, error }

final class AidRequestsState {
  const AidRequestsState({
    this.items = const [],
    this.searchQuery = '',
    this.page = 1,
    this.hasMore = true,
    this.phase = AidRequestsPhase.idle,
    this.errorMessage,
  });

  final List<AidRequestListItem> items;
  final String searchQuery;
  final int page;
  final bool hasMore;
  final AidRequestsPhase phase;
  final String? errorMessage;

  bool get isLoading => phase == AidRequestsPhase.loading;
  bool get isLoadingMore => phase == AidRequestsPhase.loadingMore;

  AidRequestsState copyWith({
    List<AidRequestListItem>? items,
    String? searchQuery,
    int? page,
    bool? hasMore,
    AidRequestsPhase? phase,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AidRequestsState(
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      phase: phase ?? this.phase,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
