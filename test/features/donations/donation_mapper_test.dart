import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/data/donation_list_page_parsed.dart';
import 'package:ngo_donation_app/features/donations/data/mappers/donation_mapper.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_enums.dart';

void main() {
  final mapper = DonationMapper();

  test('maps list row discriminators to domain enums', () {
    final row = DonationListRowParsed(
      id: 1,
      typeValue: 1,
      statusValue: 2,
      amount: 10,
      currencyDisplay: 'TL',
      transactionDate: null,
      trackingCode: 'X',
      inKindLineCount: 0,
    );
    final item = mapper.mapListRow(row);
    expect(item.type, DonationTypeKind.cash);
    expect(item.status, DonationStatusKind.verified);
    expect(item.currencyLabel, 'TL');
  });

  test('maps in-kind row', () {
    final row = DonationListRowParsed(
      id: 2,
      typeValue: 2,
      statusValue: 1,
      amount: null,
      currencyDisplay: null,
      transactionDate: null,
      trackingCode: null,
      inKindLineCount: 3,
    );
    final item = mapper.mapListRow(row);
    expect(item.type, DonationTypeKind.inKind);
    expect(item.status, DonationStatusKind.pending);
    expect(item.canDelete, isTrue);
  });
}
