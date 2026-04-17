import '../../../../core/domain/domain.dart';
import '../repositories/donation_repository.dart';

final class DeleteDonationParams {
  const DeleteDonationParams({required this.id});

  final int id;
}

final class DeleteDonation {
  const DeleteDonation(this._repository);

  final DonationRepository _repository;

  Future<AppResult<void>> call(DeleteDonationParams params) {
    return _repository.deleteDonation(params.id);
  }
}
