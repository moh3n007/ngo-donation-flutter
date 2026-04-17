import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/domain/domain.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/repositories/base_repository.dart';
import '../../../../core/utils/paged_result_mapper.dart';
import '../../domain/entities/donation_detail.dart';
import '../../domain/entities/donation_enums.dart';
import '../../domain/entities/donation_line_input.dart';
import '../../domain/entities/donation_list_item.dart';
import '../../domain/entities/donations_summary.dart';
import '../../domain/repositories/donation_repository.dart';
import '../datasources/donation_remote_datasource.dart';
import '../mappers/donation_mapper.dart';

final class DonationRepositoryImpl extends BaseRepository
    implements DonationRepository {
  DonationRepositoryImpl({
    required DonationRemoteDataSource remote,
    required DonationMapper mapper,
  }) : _remote = remote,
       _mapper = mapper;

  final DonationRemoteDataSource _remote;
  final DonationMapper _mapper;

  @override
  Future<AppResult<PageResult<DonationListItem>>> getDonations({
    DonationStatusKind? status,
    DonationTypeKind? type,
    required int page,
    required int pageSize,
  }) {
    return guard(() async {
      final dto = await _remote.fetchDonationsPage(
        status: _statusToQuery(status),
        type: _typeToQuery(type),
        page: page,
        pageSize: pageSize,
      );
      final items = dto.items.map(_mapper.mapListRow).toList();
      return mapToPageResult(
        items: items,
        page: dto.page,
        pageSize: dto.pageSize,
        totalCount: dto.totalCount,
        totalPages: dto.totalPages,
      );
    });
  }

  @override
  Future<AppResult<DonationDetail>> getDonationDetail(int id) {
    return guard(() async {
      final parsed = await _remote.fetchDonationDetail(id);
      return _mapper.mapDetail(parsed);
    });
  }

  @override
  Future<AppResult<DonationsSummary?>> getDonationsSummary() {
    return guard(() async {
      final raw = await _remote.fetchDonationsSummary();
      if (raw == null) {
        return null;
      }
      return _mapper.mapSummary(raw);
    });
  }

  @override
  Future<AppResult<void>> createDonation({
    required DonationTypeKind kind,
    double? cashAmount,
    List<DonationLineInput>? lines,
  }) {
    return guard(() async {
      final CreateDonationRequestDto body;
      if (kind == DonationTypeKind.cash) {
        final amount = cashAmount;
        if (amount == null) {
          throw const ClientFailure(message: 'Cash amount required');
        }
        body = CreateDonationRequestDto(
          type: DonationType.number1,
          amount: amount,
          currency: null,
          items: null,
        );
      } else if (kind == DonationTypeKind.inKind) {
        final list = lines;
        if (list == null || list.isEmpty) {
          throw const ClientFailure(message: 'In-kind lines required');
        }
        body = CreateDonationRequestDto(
          type: DonationType.number2,
          amount: null,
          currency: null,
          items: list
              .map(
                (e) => DonationItemLineRequestDto(
                  inventoryId: e.inventoryId,
                  quantity: e.quantity,
                ),
              )
              .toList(),
        );
      } else {
        throw const ClientFailure(message: 'Invalid donation type');
      }
      await _remote.createDonation(body);
    });
  }

  @override
  Future<AppResult<void>> deleteDonation(int id) {
    return guard(() => _remote.deleteDonation(id));
  }

  static int? _statusToQuery(DonationStatusKind? s) {
    if (s == null || s == DonationStatusKind.unknown) {
      return null;
    }
    return switch (s) {
      DonationStatusKind.pending => 1,
      DonationStatusKind.verified => 2,
      DonationStatusKind.rejected => 3,
      DonationStatusKind.unknown => null,
    };
  }

  static int? _typeToQuery(DonationTypeKind? t) {
    if (t == null || t == DonationTypeKind.unknown) {
      return null;
    }
    return switch (t) {
      DonationTypeKind.cash => 1,
      DonationTypeKind.inKind => 2,
      DonationTypeKind.unknown => null,
    };
  }
}
