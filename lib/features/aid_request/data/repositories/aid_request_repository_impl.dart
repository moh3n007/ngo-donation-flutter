import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/domain/domain.dart';
import '../../../../core/repositories/base_repository.dart';
import '../../../../core/utils/paged_result_mapper.dart';
import '../../domain/entities/aid_request_list_item.dart';
import '../../domain/repositories/aid_request_repository.dart';
import '../datasources/aid_request_remote_datasource.dart';
import '../mappers/aid_request_mapper.dart';

final class AidRequestRepositoryImpl extends BaseRepository
    implements AidRequestRepository {
  AidRequestRepositoryImpl({
    required AidRequestRemoteDataSource remote,
    required AidRequestMapper mapper,
  }) : _remote = remote,
       _mapper = mapper;

  final AidRequestRemoteDataSource _remote;
  final AidRequestMapper _mapper;

  @override
  Future<AppResult<PageResult<AidRequestListItem>>> getAidRequests({
    String? search,
    required int page,
    required int pageSize,
  }) {
    return guard(() async {
      final q = search?.trim();
      final dto = await _remote.fetchPage(
        status: null,
        search: (q == null || q.isEmpty) ? null : q,
        page: page,
        pageSize: pageSize,
      );
      final items = (dto.items ?? <AidRequestDonorListItemDto>[])
          .map(_mapper.mapItem)
          .toList();
      return mapToPageResult(
        items: items,
        page: dto.page,
        pageSize: dto.pageSize,
        totalCount: dto.totalCount,
        totalPages: dto.totalPages,
      );
    });
  }
}
