import '../../../../core/domain/domain.dart';
import '../entities/aid_request_list_item.dart';
import '../repositories/aid_request_repository.dart';

final class GetAidRequestsParams {
  const GetAidRequestsParams({
    this.search,
    required this.page,
    required this.pageSize,
  });

  final String? search;
  final int page;
  final int pageSize;
}

final class GetAidRequests {
  const GetAidRequests(this._repository);

  final AidRequestRepository _repository;

  Future<AppResult<PageResult<AidRequestListItem>>> call(
    GetAidRequestsParams params,
  ) {
    return _repository.getAidRequests(
      search: params.search,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
