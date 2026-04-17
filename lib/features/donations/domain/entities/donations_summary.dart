/// Aggregated donor donation totals from `/api/Donor/me/donations-summary`.
final class DonationsSummary {
  const DonationsSummary({
    required this.cashAmount,
    required this.currencyLabel,
    required this.inKindLines,
  });

  final double? cashAmount;
  final String? currencyLabel;
  final List<DonationsSummaryInKindLine> inKindLines;
}

final class DonationsSummaryInKindLine {
  const DonationsSummaryInKindLine({
    required this.itemName,
    required this.category,
    required this.quantity,
  });

  final String itemName;
  final String category;
  final int quantity;
}
