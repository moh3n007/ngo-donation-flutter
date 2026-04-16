import 'donor_profile.dart';

/// Result of loading the current user's donor profile from the API.
sealed class DonorProfileLookup {
  const DonorProfileLookup();
}

final class DonorProfileFound extends DonorProfileLookup {
  const DonorProfileFound(this.profile);

  final DonorProfile profile;
}

/// Backend has no donor profile for this user yet (e.g. GET /me returns 404).
final class DonorProfileMissing extends DonorProfileLookup {
  const DonorProfileMissing();
}
