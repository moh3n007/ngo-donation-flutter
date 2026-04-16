import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for DonationApi
void main() {
  final instance = NgoDonationApi().getDonationApi();

  group(DonationApi, () {
    //Future<DonationListItemDtoPagedResultDto> apiDonationGet({ DonationStatus status, DonationType type, int page, int pageSize }) async
    test('test apiDonationGet', () async {
      // TODO
    });

    //Future apiDonationIdDelete(int id) async
    test('test apiDonationIdDelete', () async {
      // TODO
    });

    //Future<DonationResponseDto> apiDonationIdGet(int id) async
    test('test apiDonationIdGet', () async {
      // TODO
    });

    //Future<DonationResponseDto> apiDonationPost({ CreateDonationRequestDto createDonationRequestDto }) async
    test('test apiDonationPost', () async {
      // TODO
    });

  });
}
