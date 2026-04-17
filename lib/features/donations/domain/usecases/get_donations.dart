import '../../../../core/domain/domain.dart';
import '../entities/donation_enums.dart';
import '../entities/donation_list_item.dart';
import '../repositories/donation_repository.dart';

final class GetDonationsParams {
  const GetDonationsParams({
    this.status,
    this.type,
    required this.page,
    required this.pageSize,
  });

  final DonationStatusKind? status;
  final DonationTypeKind? type;
  final int page;
  final int pageSize;
}

final class GetDonations {
  const GetDonations(this._repository);

  final DonationRepository _repository;

  Future<AppResult<PageResult<DonationListItem>>> call(GetDonationsParams params) {
    return _repository.getDonations(
      status: params.status,
      type: params.type,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
