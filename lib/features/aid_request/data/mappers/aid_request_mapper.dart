import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../domain/entities/aid_request_list_item.dart';

final class AidRequestMapper {
  AidRequestListItem mapItem(AidRequestDonorListItemDto dto) {
    return AidRequestListItem(
      beneficiaryName: dto.beneficiaryName,
      itemName: dto.itemName,
      category: dto.category,
      createdAt: dto.createdAt,
    );
  }
}
