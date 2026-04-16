import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for AuthApi
void main() {
  final instance = NgoDonationApi().getAuthApi();

  group(AuthApi, () {
    //Future<AuthResponseDto> apiAuthLoginDonorPost({ LoginRequestDto loginRequestDto }) async
    test('test apiAuthLoginDonorPost', () async {
      // TODO
    });

    //Future<AuthResponseDto> apiAuthRefreshDonorPost({ RefreshTokenRequestDto refreshTokenRequestDto }) async
    test('test apiAuthRefreshDonorPost', () async {
      // TODO
    });

    //Future<AuthResponseDto> apiAuthRegisterPost({ RegisterRequestDto registerRequestDto }) async
    test('test apiAuthRegisterPost', () async {
      // TODO
    });

  });
}
