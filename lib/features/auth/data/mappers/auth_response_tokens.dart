import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/storage/secure_token_storage.dart';

/// Maps [AuthResponseDto] transport tokens into [StoredSessionTokens].
StoredSessionTokens storedTokensFromAuthResponse(AuthResponseDto dto) {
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
