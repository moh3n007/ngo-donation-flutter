import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/features/home/data/home_donation_list_parsed.dart';

void main() {
  test('parses TL currency and int type/status without generated enums', () {
    final json = <String, dynamic>{
      'items': [
        {
          'id': 3,
          'donorId': 1,
          'donor': null,
          'type': 1,
          'amount': 1000.00,
          'currency': 'TL',
          'status': 2,
          'transactionDate': '2026-04-12T19:23:44.262224',
          'trackingCode': 'DON-x',
          'reviewedAt': null,
          'reviewedBy': null,
          'items': <dynamic>[],
        },
        {
          'id': 7,
          'donorId': 1,
          'donor': null,
          'type': 2,
          'amount': null,
          'currency': null,
          'status': 1,
          'transactionDate': '2026-04-15T21:08:13.514526',
          'trackingCode': 'DON-y',
          'reviewedAt': null,
          'reviewedBy': null,
          'items': [
            {'inventoryId': 7, 'quantity': 20},
            {'inventoryId': 8, 'quantity': 5},
          ],
        },
      ],
      'totalCount': 2,
      'page': 1,
      'pageSize': 20,
      'totalPages': 1,
    };

    final page = DonationListPageParsed.fromJson(json);
    expect(page.totalCount, 2);
    expect(page.items, hasLength(2));

    final cash = page.items.firstWhere((e) => e.id == 3);
    expect(cash.typeValue, 1);
    expect(cash.statusValue, 2);
    expect(cash.amount, 1000.0);
    expect(cash.currencyDisplay, 'TL');

    final inKind = page.items.firstWhere((e) => e.id == 7);
    expect(inKind.typeValue, 2);
    expect(inKind.amount, isNull);
    expect(inKind.currencyDisplay, isNull);
    expect(inKind.inKindLineCount, 2);
  });
}
