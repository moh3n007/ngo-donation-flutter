import '../domain/pagination.dart';

/// Maps OpenAPI-style `*PagedResultDto` fields into [PageResult].
///
/// Pass nullable fields from generated DTOs; defaults match typical backend paging.
PageResult<T> mapToPageResult<T>({
  required List<T> items,
  int? page,
  int? pageSize,
  int? totalCount,
  int? totalPages,
}) {
  return PageResult<T>(
    items: items,
    page: page ?? 1,
    pageSize: pageSize ?? items.length,
    totalCount: totalCount,
    totalPages: totalPages,
  );
}
