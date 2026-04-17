/// Client-validated line for in-kind donation creation.
final class DonationLineInput {
  const DonationLineInput({
    required this.inventoryId,
    required this.quantity,
  });

  final int inventoryId;
  final int quantity;
}
