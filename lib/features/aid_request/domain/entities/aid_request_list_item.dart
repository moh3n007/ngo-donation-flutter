/// Donor-facing aid request row (read-only).
final class AidRequestListItem {
  const AidRequestListItem({
    this.beneficiaryName,
    this.itemName,
    this.category,
    this.createdAt,
  });

  final String? beneficiaryName;
  final String? itemName;
  final String? category;
  final DateTime? createdAt;
}
