/// Donor-facing inventory row / detail (read-only).
final class InventoryItem {
  const InventoryItem({this.id, this.itemName, this.category, this.imageUrl});

  final int? id;
  final String? itemName;
  final String? category;
  final String? imageUrl;
}
