import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for InventoryApi
void main() {
  final instance = NgoDonationApi().getInventoryApi();

  group(InventoryApi, () {
    //Future<InventoryItemPublicDtoPagedResultDto> apiInventoryGet({ String category, String search, String sortBy, String sortDirection, int page, int pageSize }) async
    test('test apiInventoryGet', () async {
      // TODO
    });

    //Future<InventoryItemPublicDto> apiInventoryIdGet(int id) async
    test('test apiInventoryIdGet', () async {
      // TODO
    });

  });
}
