/// Donor profile as used by the app (domain layer).
final class DonorProfile {
  const DonorProfile({
    required this.id,
    this.phoneNumber,
    this.address,
    this.city,
    this.country,
    this.organizationName,
    this.donorTypeDiscriminator,
  });

  final int id;
  final String? phoneNumber;
  final String? address;
  final String? city;
  final String? country;
  final String? organizationName;

  /// `1` or `2` when known (see `docs/enum-mapping.md`); `null` if absent.
  final int? donorTypeDiscriminator;
}
