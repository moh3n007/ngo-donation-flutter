/// Values map to backend [DonorType] (1 or 2) via the repository; labels are unresolved — see `docs/enum-mapping.md`.
final class CreateDonorProfileParams {
  const CreateDonorProfileParams({
    required this.donorTypeDiscriminator,
    required this.phoneNumber,
    this.address,
    this.city,
    this.country,
    this.organizationName,
  });

  /// Backend enum discriminator: `1` or `2`.
  final int donorTypeDiscriminator;
  final String phoneNumber;
  final String? address;
  final String? city;
  final String? country;
  final String? organizationName;
}
