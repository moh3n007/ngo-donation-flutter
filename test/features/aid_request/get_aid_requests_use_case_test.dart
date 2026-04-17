import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/domain.dart';
import 'package:ngo_donation_app/features/aid_request/domain/entities/aid_request_list_item.dart';
import 'package:ngo_donation_app/features/aid_request/domain/repositories/aid_request_repository.dart';
import 'package:ngo_donation_app/features/aid_request/domain/usecases/get_aid_requests.dart';

final class _FakeAidRepo implements AidRequestRepository {
  _FakeAidRepo(this._page);

  final PageResult<AidRequestListItem> _page;

  @override
  Future<AppResult<PageResult<AidRequestListItem>>> getAidRequests({
    String? search,
    required int page,
    required int pageSize,
  }) async {
    return AppResult.ok(_page);
  }
}

void main() {
  test('GetAidRequests delegates to repository', () async {
    final item = AidRequestListItem(
      beneficiaryName: 'B',
      itemName: 'Item',
      category: 'C',
      createdAt: null,
    );
    final uc = GetAidRequests(
      _FakeAidRepo(
        PageResult<AidRequestListItem>(
          items: [item],
          page: 1,
          pageSize: 10,
        ),
      ),
    );
    final r = await uc.call(
      const GetAidRequestsParams(page: 1, pageSize: 10),
    );
    expect(r.valueOrNull?.items.first.itemName, 'Item');
  });
}
