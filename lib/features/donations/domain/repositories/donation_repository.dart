import '../../../../core/domain/domain.dart';
import '../entities/donation_detail.dart';
import '../entities/donation_enums.dart';
import '../entities/donation_line_input.dart';
import '../entities/donation_list_item.dart';
import '../entities/donations_summary.dart';

abstract interface class DonationRepository {
  Future<AppResult<PageResult<DonationListItem>>> getDonations({
    DonationStatusKind? status,
    DonationTypeKind? type,
    required int page,
    required int pageSize,
  });

  Future<AppResult<DonationDetail>> getDonationDetail(int id);

  Future<AppResult<DonationsSummary?>> getDonationsSummary();

  Future<AppResult<void>> createDonation({
    required DonationTypeKind kind,
    double? cashAmount,
    List<DonationLineInput>? lines,
  });

  Future<AppResult<void>> deleteDonation(int id);
}
