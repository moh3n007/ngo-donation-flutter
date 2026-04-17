import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/domain.dart';
import 'package:ngo_donation_app/core/error/failure.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_detail.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_enums.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_line_input.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_list_item.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donations_summary.dart';
import 'package:ngo_donation_app/features/donations/domain/repositories/donation_repository.dart';
import 'package:ngo_donation_app/features/donations/domain/usecases/create_donation.dart';
import 'package:ngo_donation_app/features/donations/domain/usecases/delete_donation.dart';
import 'package:ngo_donation_app/features/donations/domain/usecases/get_donation_details.dart';
import 'package:ngo_donation_app/features/donations/domain/usecases/get_donations.dart';
import 'package:ngo_donation_app/features/donations/domain/usecases/get_donations_summary.dart';

final class _FakeDonationRepository implements DonationRepository {
  _FakeDonationRepository({
    this.listResult,
    this.detailResult,
    this.summaryResult,
  });

  AppResult<PageResult<DonationListItem>>? listResult;
  AppResult<DonationDetail>? detailResult;
  AppResult<DonationsSummary?>? summaryResult;

  @override
  Future<AppResult<PageResult<DonationListItem>>> getDonations({
    DonationStatusKind? status,
    DonationTypeKind? type,
    required int page,
    required int pageSize,
  }) async {
    return listResult ??
        AppResult.ok(
          PageResult<DonationListItem>(
            items: const [],
            page: page,
            pageSize: pageSize,
          ),
        );
  }

  @override
  Future<AppResult<DonationDetail>> getDonationDetail(int id) async {
    return detailResult ??
        AppResult.err(const ClientFailure(message: 'no detail'));
  }

  @override
  Future<AppResult<DonationsSummary?>> getDonationsSummary() async {
    return summaryResult ?? const AppResult.ok(null);
  }

  @override
  Future<AppResult<void>> createDonation({
    required DonationTypeKind kind,
    double? cashAmount,
    List<DonationLineInput>? lines,
  }) async {
    return const AppResult.ok(null);
  }

  @override
  Future<AppResult<void>> deleteDonation(int id) async {
    return const AppResult.ok(null);
  }
}

void main() {
  test('GetDonations delegates with params', () async {
    final item = DonationListItem(
      id: 1,
      type: DonationTypeKind.cash,
      status: DonationStatusKind.pending,
      amount: 1,
      currencyLabel: 'TL',
      submittedAt: null,
      trackingCode: null,
      inKindLineCount: 0,
    );
    final uc = GetDonations(
      _FakeDonationRepository(
        listResult: AppResult.ok(
          PageResult<DonationListItem>(
            items: [item],
            page: 1,
            pageSize: 10,
          ),
        ),
      ),
    );
    final r = await uc.call(
      const GetDonationsParams(page: 1, pageSize: 10),
    );
    expect(r.valueOrNull?.items.first.id, 1);
  });

  test('CreateDonation delegates', () async {
    final uc = CreateDonation(_FakeDonationRepository());
    final r = await uc.call(kind: DonationTypeKind.cash, cashAmount: 10);
    expect(r.isSuccess, isTrue);
  });

  test('DeleteDonation delegates', () async {
    final uc = DeleteDonation(_FakeDonationRepository());
    final r = await uc.call(const DeleteDonationParams(id: 3));
    expect(r.isSuccess, isTrue);
  });

  test('GetDonationDetails delegates', () async {
    final detail = DonationDetail(
      id: 1,
      type: DonationTypeKind.cash,
      status: DonationStatusKind.pending,
      amount: 5,
      currencyLabel: 'TL',
      submittedAt: null,
      trackingCode: 't',
      lines: const [],
    );
    final uc = GetDonationDetails(
      _FakeDonationRepository(detailResult: AppResult.ok(detail)),
    );
    final r = await uc.call(const GetDonationDetailsParams(id: 1));
    expect(r.valueOrNull?.trackingCode, 't');
  });

  test('GetDonationsSummary delegates', () async {
    final uc = GetDonationsSummary(
      _FakeDonationRepository(
        summaryResult: const AppResult.ok(
          DonationsSummary(
            cashAmount: 1,
            currencyLabel: 'TL',
            inKindLines: [],
          ),
        ),
      ),
    );
    final r = await uc.call();
    expect(r.valueOrNull?.cashAmount, 1);
  });
}
