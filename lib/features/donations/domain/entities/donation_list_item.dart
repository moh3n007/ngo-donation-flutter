import 'donation_enums.dart';

/// List row for donor donations.
final class DonationListItem {
  const DonationListItem({
    required this.id,
    required this.type,
    required this.status,
    required this.amount,
    required this.currencyLabel,
    required this.submittedAt,
    required this.trackingCode,
    required this.inKindLineCount,
  });

  final int id;
  final DonationTypeKind type;
  final DonationStatusKind status;
  final double? amount;

  /// Display label for currency (e.g. TRY, TL).
  final String? currencyLabel;
  final DateTime? submittedAt;
  final String? trackingCode;
  final int? inKindLineCount;

  bool get canDelete => status == DonationStatusKind.pending;
}
