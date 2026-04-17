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
      address: dto.address,
      city: dto.city,
      country: dto.country,
      organizationName: dto.organizationName,
      donorTypeDiscriminator: _donorTypeDiscriminator(dto.donorType),
    );
  }

  int? _donorTypeDiscriminator(DonorType? type) {
    return switch (type) {
      DonorType.number1 => 1,
      DonorType.number2 => 2,
      null => null,
    };
  }
}
