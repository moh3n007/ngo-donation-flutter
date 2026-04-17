import '../../../../core/domain/domain.dart';
import '../entities/donation_enums.dart';
import '../entities/donation_line_input.dart';
import '../repositories/donation_repository.dart';

final class CreateDonation {
  const CreateDonation(this._repository);

  final DonationRepository _repository;

  Future<AppResult<void>> call({
    required DonationTypeKind kind,
    double? cashAmount,
    List<DonationLineInput>? lines,
  }) {
    return _repository.createDonation(
      kind: kind,
      cashAmount: cashAmount,
      lines: lines,
    );
  }
}
