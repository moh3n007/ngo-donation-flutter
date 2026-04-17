/// Update payload; optional fields are trimmed in the repository (empty → null on the wire).
final class UpdateDonorProfileParams {
  const UpdateDonorProfileParams({
    required this.phoneNumber,
    this.address,
    this.city,
    this.country,
    this.organizationName,
  });

  final String phoneNumber;
  final String? address;
  final String? city;
  final String? country;
  final String? organizationName;
}
