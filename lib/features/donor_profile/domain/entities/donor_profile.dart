/// Donor profile as used by the app (domain layer).
final class DonorProfile {
  const DonorProfile({
    required this.id,
    this.phoneNumber,
    this.city,
    this.country,
  });

  final int id;
  final String? phoneNumber;
  final String? city;
  final String? country;
}
