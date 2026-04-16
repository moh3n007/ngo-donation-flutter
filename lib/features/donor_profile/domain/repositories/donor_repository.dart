import '../../../../core/domain/result.dart';
import '../entities/create_donor_profile_params.dart';
import '../entities/donor_profile.dart';
import '../entities/donor_profile_lookup.dart';

abstract interface class DonorRepository {
  Future<AppResult<DonorProfileLookup>> getMyProfile();

  Future<AppResult<DonorProfile>> createProfile(CreateDonorProfileParams params);
}
