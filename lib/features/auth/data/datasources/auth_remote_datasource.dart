import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/network/base_api_service.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.watch(ngoApiClientProvider));
});

final class AuthRemoteDataSource extends BaseApiService {
  AuthRemoteDataSource(super.client);

  Future<AuthResponseDto> login({
    required String email,
    required String password,
  }) {
    return invokeData(
      () => client.auth.apiAuthLoginDonorPost(
        loginRequestDto: LoginRequestDto(email: email, password: password),
      ),
    );
  }

  Future<AuthResponseDto> register({
    required String fullName,
    required String email,
    required String password,
  }) {
    return invokeData(
      () => client.auth.apiAuthRegisterPost(
        registerRequestDto: RegisterRequestDto(
          fullName: fullName,
          email: email,
          password: password,
        ),
      ),
    );
  }
}
