import '../../../../core/domain/result.dart';
import '../entities/donor_profile_lookup.dart';
import '../repositories/donor_repository.dart';

final class GetDonorProfile {
  const GetDonorProfile(this._repository);

  final DonorRepository _repository;

  Future<AppResult<DonorProfileLookup>> call() => _repository.getMyProfile();
}
