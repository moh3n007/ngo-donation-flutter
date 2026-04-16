import '../../../../core/domain/result.dart';
import '../entities/create_donor_profile_params.dart';
import '../entities/donor_profile.dart';
import '../repositories/donor_repository.dart';

final class CreateDonorProfile {
  const CreateDonorProfile(this._repository);

  final DonorRepository _repository;

  Future<AppResult<DonorProfile>> call(CreateDonorProfileParams params) =>
      _repository.createProfile(params);
}
