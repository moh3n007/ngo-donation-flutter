import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import 'package:ngo_donation_app/features/aid_request/data/mappers/aid_request_mapper.dart';

void main() {
  group('AidRequestMapper', () {
    final mapper = AidRequestMapper();

    test('mapItem copies DTO fields', () {
      final dto = AidRequestDonorListItemDto(
        beneficiaryName: 'A',
        itemName: 'B',
        category: 'Food',
        createdAt: DateTime.utc(2025, 1, 2),
      );
      final entity = mapper.mapItem(dto);
      expect(entity.beneficiaryName, 'A');
      expect(entity.itemName, 'B');
      expect(entity.category, 'Food');
      expect(entity.createdAt, dto.createdAt);
    });
  });
}
