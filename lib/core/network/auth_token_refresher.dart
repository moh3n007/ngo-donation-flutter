import 'package:dio/dio.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../error/dio_error_mapper.dart';
import '../error/failure.dart';
import '../storage/secure_token_storage.dart';

/// Calls [AuthApi.apiAuthRefreshDonorPost] on a **plain** [Dio] (no auth/refresh interceptors).
final class AuthTokenRefresher {
  AuthTokenRefresher({
    required Dio refreshDio,
    required SecureTokenStorage tokenStorage,
  }) : _api = AuthApi(refreshDio),
       _tokenStorage = tokenStorage;

  final AuthApi _api;
  final SecureTokenStorage _tokenStorage;

  /// Reads the stored refresh token, exchanges it for new tokens, and persists them.
  ///
  /// Returns the response body (includes optional [AuthResponseDto.user]).
  /// Throws [Failure] subclasses on invalid refresh or transport errors.
  Future<AuthResponseDto> refreshAndPersist() async {
    final refresh = await _tokenStorage.readRefreshToken();
    if (refresh == null) {
      await _tokenStorage.clear();
      throw const UnauthorizedFailure(message: 'Session expired');
    }

    try {
      final response = await _api.apiAuthRefreshDonorPost(
        refreshTokenRequestDto: RefreshTokenRequestDto(refreshToken: refresh),
      );
      final data = response.data;
      if (data == null) {
        await _tokenStorage.clear();
        throw const ClientFailure(message: 'Empty refresh response');
      }
      final tokens = _tokensFromAuthResponse(data);
      await _tokenStorage.write(tokens);
      return data;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) {
        await _tokenStorage.clear();
      }
      throw mapDioException(e);
    }
  }

  StoredSessionTokens _tokensFromAuthResponse(AuthResponseDto dto) {
    final access = dto.accessToken;
    final refresh = dto.refreshToken;
    if (access == null || refresh == null) {
      throw const FormatException('Auth response missing tokens');
    }
    return StoredSessionTokens(
      accessToken: access,
      refreshToken: refresh,
      accessExpiresAtUtc: dto.expiresAtUtc,
      refreshExpiresAtUtc: dto.refreshTokenExpiresAtUtc,
    );
  }
}
