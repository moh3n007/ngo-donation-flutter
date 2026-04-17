import '../../../../core/domain/result.dart';
import '../entities/donor_profile.dart';
import '../entities/update_donor_profile_params.dart';
import '../repositories/donor_repository.dart';

final class UpdateDonorProfile {
  const UpdateDonorProfile(this._repository);

  final DonorRepository _repository;

  Future<AppResult<DonorProfile>> call(UpdateDonorProfileParams params) =>
      _repository.updateProfile(params);
}
