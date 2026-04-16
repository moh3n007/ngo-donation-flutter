import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../domain/entities/donor_profile.dart';

final class DonorProfileMapper {
  DonorProfile mapDto(DonorProfileResponseDto dto) {
    final id = dto.id;
    if (id == null) {
      throw const FormatException('DonorProfileResponseDto missing id');
    }
    return DonorProfile(
      id: id,
      phoneNumber: dto.phoneNumber,
      city: dto.city,
      country: dto.country,
    );
  }
}
