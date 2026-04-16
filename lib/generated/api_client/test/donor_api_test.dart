import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for DonorApi
void main() {
  final instance = NgoDonationApi().getDonorApi();

  group(DonorApi, () {
    //Future<DonorDonationsSummaryDto> apiDonorMeDonationsSummaryGet() async
    test('test apiDonorMeDonationsSummaryGet', () async {
      // TODO
    });

    //Future<DonorProfileResponseDto> apiDonorMeGet() async
    test('test apiDonorMeGet', () async {
      // TODO
    });

    //Future<DonorProfileResponseDto> apiDonorMePut({ UpdateDonorProfileRequestDto updateDonorProfileRequestDto }) async
    test('test apiDonorMePut', () async {
      // TODO
    });

    //Future<DonorProfileResponseDto> apiDonorPost({ CreateDonorProfileRequestDto createDonorProfileRequestDto }) async
    test('test apiDonorPost', () async {
      // TODO
    });

  });
}
