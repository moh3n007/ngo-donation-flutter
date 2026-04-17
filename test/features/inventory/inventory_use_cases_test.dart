import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/domain.dart';
import 'package:ngo_donation_app/features/inventory/domain/entities/inventory_item.dart';
import 'package:ngo_donation_app/features/inventory/domain/entities/inventory_list_sort.dart';
import 'package:ngo_donation_app/features/inventory/domain/repositories/inventory_repository.dart';
import 'package:ngo_donation_app/features/inventory/domain/usecases/get_inventory_details.dart';
import 'package:ngo_donation_app/features/inventory/domain/usecases/get_inventory_items.dart';

final class _FakeInventoryRepo implements InventoryRepository {
  _FakeInventoryRepo({this.paged, this.single});

  final PageResult<InventoryItem>? paged;
  final InventoryItem? single;

  @override
  Future<AppResult<PageResult<InventoryItem>>> getInventoryItems({
    String? search,
    String? category,
    InventoryListSort sort = InventoryListSort.relevance,
    required int page,
    required int pageSize,
  }) async {
    return AppResult.ok(paged!);
  }

  @override
  Future<AppResult<InventoryItem>> getInventoryItem(int id) async {
    return AppResult.ok(single!);
  }
}

void main() {
  test('GetInventoryItems delegates', () async {
    final item = InventoryItem(
      id: 1,
      itemName: 'Water',
      category: 'Drinks',
      imageUrl: null,
    );
    final uc = GetInventoryItems(
      _FakeInventoryRepo(
        paged: PageResult<InventoryItem>(
          items: [item],
          page: 1,
          pageSize: 20,
        ),
      ),
    );
    final r = await uc.call(
      const GetInventoryItemsParams(page: 1, pageSize: 20),
    );
    expect(r.valueOrNull?.items.first.itemName, 'Water');
  });

  test('GetInventoryDetails delegates', () async {
    final item = InventoryItem(
      id: 9,
      itemName: 'Blankets',
      category: 'Shelter',
      imageUrl: null,
    );
    final uc = GetInventoryDetails(
      _FakeInventoryRepo(single: item),
    );
    final r = await uc.call(const GetInventoryDetailsParams(id: 9));
    expect(r.valueOrNull?.id, 9);
  });
}
