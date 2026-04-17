import 'donation_enums.dart';

final class DonationInKindLine {
  const DonationInKindLine({required this.inventoryId, required this.quantity});

  final int? inventoryId;
  final int? quantity;
}

/// Full donation record (detail screen).
final class DonationDetail {
  const DonationDetail({
    required this.id,
    required this.type,
    required this.status,
    required this.amount,
    required this.currencyLabel,
    required this.submittedAt,
    required this.trackingCode,
    required this.lines,
  });

  final int id;
  final DonationTypeKind type;
  final DonationStatusKind status;
  final double? amount;
  final String? currencyLabel;
  final DateTime? submittedAt;
  final String? trackingCode;
  final List<DonationInKindLine> lines;

  bool get canDelete => status == DonationStatusKind.pending;
}
