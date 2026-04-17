import '../../../../core/domain/domain.dart';
import '../entities/aid_request_list_item.dart';

abstract interface class AidRequestRepository {
  Future<AppResult<PageResult<AidRequestListItem>>> getAidRequests({
    String? search,
    required int page,
    required int pageSize,
  });
}
