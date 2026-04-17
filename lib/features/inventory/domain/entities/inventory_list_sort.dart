/// Client-side sort option for the inventory list API (`SortBy` / `SortDirection`).
///
/// Query string values are resolved in the data layer; see `docs/enum-mapping.md` if
/// the backend documents different tokens.
enum InventoryListSort {
  /// Backend default ordering — no sort query params sent.
  relevance,

  /// Sort by item name ascending.
  nameAsc,

  /// Sort by item name descending.
  nameDesc,

  /// Sort by category ascending.
  categoryAsc,

  /// Sort by category descending.
  categoryDesc,
}
