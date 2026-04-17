import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import 'package:ngo_donation_app/features/inventory/data/mappers/inventory_mapper.dart';

void main() {
  group('InventoryMapper', () {
    final mapper = InventoryMapper();

    test('mapItem copies DTO fields', () {
      final dto = InventoryItemPublicDto(
        id: 42,
        itemName: 'Blankets',
        category: 'Shelter',
        imageUrl: '/media/x.png',
      );
      final entity = mapper.mapItem(dto);
      expect(entity.id, 42);
      expect(entity.itemName, 'Blankets');
      expect(entity.category, 'Shelter');
      expect(entity.imageUrl, '/media/x.png');
    });
  });
}
