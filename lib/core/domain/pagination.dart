/// Common pagination request shape aligned with backend `page` / `pageSize` query params.
final class PageQuery {
  const PageQuery({required this.page, required this.pageSize});

  final int page;
  final int pageSize;
}

/// Domain view of a single page of items plus optional totals from paged API responses.
final class PageResult<T> {
  const PageResult({
    required this.items,
    required this.page,
    required this.pageSize,
    this.totalCount,
    this.totalPages,
  });

  final List<T> items;
  final int page;
  final int pageSize;
  final int? totalCount;
  final int? totalPages;
}
