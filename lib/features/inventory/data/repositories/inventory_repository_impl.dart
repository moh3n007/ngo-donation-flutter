import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/domain/domain.dart';
import '../../../../core/repositories/base_repository.dart';
import '../../../../core/utils/paged_result_mapper.dart';
import '../../domain/entities/inventory_item.dart';
import '../../domain/entities/inventory_list_sort.dart';
import '../../domain/repositories/inventory_repository.dart';
import '../datasources/inventory_remote_datasource.dart';
import '../mappers/inventory_mapper.dart';
import '../mappers/inventory_sort_api_mapper.dart';

final class InventoryRepositoryImpl extends BaseRepository
    implements InventoryRepository {
  InventoryRepositoryImpl({
    required InventoryRemoteDataSource remote,
    required InventoryMapper mapper,
    required InventorySortApiMapper sortMapper,
  }) : _remote = remote,
       _mapper = mapper,
       _sortMapper = sortMapper;

  final InventoryRemoteDataSource _remote;
  final InventoryMapper _mapper;
  final InventorySortApiMapper _sortMapper;

  @override
  Future<AppResult<PageResult<InventoryItem>>> getInventoryItems({
    String? search,
    String? category,
    InventoryListSort sort = InventoryListSort.relevance,
    required int page,
    required int pageSize,
  }) {
    return guard(() async {
      final q = search?.trim();
      final c = category?.trim();
      final (sortBy, sortDirection) = _sortMapper.toQueryPair(sort);
      final dto = await _remote.fetchPage(
        search: (q == null || q.isEmpty) ? null : q,
        category: (c == null || c.isEmpty) ? null : c,
        sortBy: sortBy,
        sortDirection: sortDirection,
        page: page,
        pageSize: pageSize,
      );
      final items = (dto.items ?? <InventoryItemPublicDto>[])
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

  @override
  Future<AppResult<InventoryItem>> getInventoryItem(int id) {
    return guard(() async {
      final dto = await _remote.fetchById(id);
      return _mapper.mapItem(dto);
    });
  }
}
