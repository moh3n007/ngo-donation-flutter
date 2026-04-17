import '../../../../core/domain/result.dart';
import '../entities/create_donor_profile_params.dart';
import '../entities/donor_profile.dart';
import '../entities/donor_profile_lookup.dart';
import '../entities/update_donor_profile_params.dart';

abstract interface class DonorRepository {
  Future<AppResult<DonorProfileLookup>> getMyProfile();

  Future<AppResult<DonorProfile>> createProfile(CreateDonorProfileParams params);

  Future<AppResult<DonorProfile>> updateProfile(UpdateDonorProfileParams params);
}
