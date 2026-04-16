import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for AidRequestApi
void main() {
  final instance = NgoDonationApi().getAidRequestApi();

  group(AidRequestApi, () {
    //Future<AidRequestDonorListItemDtoPagedResultDto> apiAidRequestGet({ AidRequestStatus status, String search, int page, int pageSize }) async
    test('test apiAidRequestGet', () async {
      // TODO
    });

  });
}
