import '../../../../core/data/donation_list_page_parsed.dart';
import '../../../../core/data/donor_donations_summary_parsed.dart';
import '../../domain/entities/donation_detail.dart';
import '../../domain/entities/donation_enums.dart';
import '../../domain/entities/donation_list_item.dart';
import '../../domain/entities/donations_summary.dart';
import '../parsers/donation_detail_parsed.dart';

final class DonationMapper {
  DonationListItem mapListRow(DonationListRowParsed row) {
    return DonationListItem(
      id: row.id,
      type: mapType(row.typeValue),
      status: mapStatus(row.statusValue),
      amount: row.amount,
      currencyLabel: row.currencyDisplay,
      submittedAt: row.transactionDate,
      trackingCode: row.trackingCode,
      inKindLineCount: row.inKindLineCount,
    );
  }

  DonationDetail mapDetail(DonationDetailParsed d) {
    return DonationDetail(
      id: d.id,
      type: mapType(d.typeValue),
      status: mapStatus(d.statusValue),
      amount: d.amount,
      currencyLabel: d.currencyDisplay,
      submittedAt: d.transactionDate,
      trackingCode: d.trackingCode,
      lines: d.lines
          .map(
            (e) => DonationInKindLine(
              inventoryId: e.inventoryId,
              quantity: e.quantity,
            ),
          )
          .toList(),
    );
  }

  DonationsSummary mapSummary(DonorDonationsSummaryParsed s) {
    return DonationsSummary(
      cashAmount: s.cashAmount,
      currencyLabel: s.currencyDisplay,
      inKindLines: s.inKindLines
          .map(
            (e) => DonationsSummaryInKindLine(
              itemName: e.itemName,
              category: e.category,
              quantity: e.quantity,
            ),
          )
          .toList(),
    );
  }

  DonationTypeKind mapType(int? v) {
    switch (v) {
      case 1:
        return DonationTypeKind.cash;
      case 2:
        return DonationTypeKind.inKind;
      default:
        return DonationTypeKind.unknown;
    }
  }

  DonationStatusKind mapStatus(int? v) {
    switch (v) {
      case 1:
        return DonationStatusKind.pending;
      case 2:
        return DonationStatusKind.verified;
      case 3:
        return DonationStatusKind.rejected;
      default:
        return DonationStatusKind.unknown;
    }
  }
}
