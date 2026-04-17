import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/network/client/ngo_api_client.dart';
import 'package:ngo_donation_app/features/inventory/data/datasources/inventory_remote_datasource.dart';
import 'package:ngo_donation_app/features/inventory/data/mappers/inventory_mapper.dart';
import 'package:ngo_donation_app/features/inventory/data/mappers/inventory_sort_api_mapper.dart';
import 'package:ngo_donation_app/features/inventory/data/repositories/inventory_repository_impl.dart';

import '../../support/stub_dio.dart';

void main() {
  InventoryRepositoryImpl buildRepo(List<StubHttpRule> rules) {
    final dio = createStubDio(rules: rules);
    final remote = InventoryRemoteDataSource(NgoApiClient(dio));
    return InventoryRepositoryImpl(
      remote: remote,
      mapper: InventoryMapper(),
      sortMapper: const InventorySortApiMapper(),
    );
  }

  test('getInventoryItems maps paged stub', () async {
    final repo = buildRepo([
      StubHttpRule(
        method: 'GET',
        pathEquals: '/api/Inventory',
        responseData: <String, dynamic>{
          'items': [
            <String, dynamic>{
              'id': 5,
              'itemName': 'Rice',
              'category': 'Food',
            },
          ],
          'totalCount': 1,
          'page': 1,
          'pageSize': 20,
          'totalPages': 1,
        },
      ),
    ]);
    final r = await repo.getInventoryItems(page: 1, pageSize: 20);
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull!.items.first.itemName, 'Rice');
  });

  test('getInventoryItem maps detail stub', () async {
    final repo = buildRepo([
      StubHttpRule(
        method: 'GET',
        pathEquals: '/api/Inventory/5',
        responseData: <String, dynamic>{
          'id': 5,
          'itemName': 'Rice',
          'category': 'Food',
        },
      ),
    ]);
    final r = await repo.getInventoryItem(5);
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull!.id, 5);
  });
}
