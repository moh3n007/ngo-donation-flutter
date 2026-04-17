import '../../../../core/domain/domain.dart';
import '../entities/donations_summary.dart';
import '../repositories/donation_repository.dart';

final class GetDonationsSummary {
  const GetDonationsSummary(this._repository);

  final DonationRepository _repository;

  Future<AppResult<DonationsSummary?>> call() {
    return _repository.getDonationsSummary();
  }
}
