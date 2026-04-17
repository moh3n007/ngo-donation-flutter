import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../domain/entities/inventory_item.dart';

final class InventoryMapper {
  InventoryItem mapItem(InventoryItemPublicDto dto) {
    return InventoryItem(
      id: dto.id,
      itemName: dto.itemName,
      category: dto.category,
      imageUrl: dto.imageUrl,
    );
  }
}
