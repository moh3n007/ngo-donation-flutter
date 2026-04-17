import '../../../../core/domain/domain.dart';
import '../entities/donation_detail.dart';
import '../repositories/donation_repository.dart';

final class GetDonationDetailsParams {
  const GetDonationDetailsParams({required this.id});

  final int id;
}

final class GetDonationDetails {
  const GetDonationDetails(this._repository);

  final DonationRepository _repository;

  Future<AppResult<DonationDetail>> call(GetDonationDetailsParams params) {
    return _repository.getDonationDetail(params.id);
  }
}
