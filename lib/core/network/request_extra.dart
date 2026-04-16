/// [RequestOptions.extra] keys used by core network interceptors.
abstract final class RequestExtra {
  /// Set after one automatic refresh retry to avoid loops.
  static const String retriedAfterRefresh = 'ngo_retried_after_refresh';
}
