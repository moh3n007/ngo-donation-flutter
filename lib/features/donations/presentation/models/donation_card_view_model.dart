import '../../domain/entities/donation_enums.dart';
import '../../domain/entities/donation_list_item.dart';

/// Shared row data for donation list tiles and home “recent activity” items.
final class DonationCardViewModel {
  const DonationCardViewModel({
    required this.id,
    required this.typeValue,
    required this.statusValue,
    required this.amount,
    required this.currencyLabel,
    required this.submittedAt,
    required this.inKindLineCount,
    this.trackingCode,
  });

  final int id;

  /// 1 = cash, 2 = in-kind (matches API / home raw).
  final int? typeValue;

  /// 1 = pending, 2 = verified, 3 = rejected.
  final int? statusValue;

  final double? amount;
  final String? currencyLabel;
  final DateTime? submittedAt;
  final int? inKindLineCount;
  final String? trackingCode;

  factory DonationCardViewModel.fromListItem(DonationListItem item) {
    return DonationCardViewModel(
      id: item.id,
      typeValue: switch (item.type) {
        DonationTypeKind.cash => 1,
        DonationTypeKind.inKind => 2,
        DonationTypeKind.unknown => null,
      },
      statusValue: switch (item.status) {
        DonationStatusKind.pending => 1,
        DonationStatusKind.verified => 2,
        DonationStatusKind.rejected => 3,
        DonationStatusKind.unknown => null,
      },
      amount: item.amount,
      currencyLabel: item.currencyLabel,
      submittedAt: item.submittedAt,
      inKindLineCount: item.inKindLineCount,
      trackingCode: item.trackingCode,
    );
  }
}
