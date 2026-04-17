import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';
import 'package:ngo_donation_app/features/donor_profile/data/mappers/donor_profile_mapper.dart';

void main() {
  test('mapDto maps id and optional fields', () {
    final dto = DonorProfileResponseDto(
      id: 42,
      donorType: DonorType.number2,
      phoneNumber: '+90 555',
      address: 'Line 1',
      city: 'Istanbul',
      country: 'TR',
      organizationName: 'ACME',
    );
    final entity = DonorProfileMapper().mapDto(dto);
    expect(entity.id, 42);
    expect(entity.donorTypeDiscriminator, 2);
    expect(entity.phoneNumber, '+90 555');
    expect(entity.address, 'Line 1');
    expect(entity.city, 'Istanbul');
    expect(entity.country, 'TR');
    expect(entity.organizationName, 'ACME');
  });

  test('mapDto throws when id is null', () {
    final dto = DonorProfileResponseDto();
    expect(
      () => DonorProfileMapper().mapDto(dto),
      throwsA(isA<FormatException>()),
    );
  });
}
