import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keys for persisted session material. Values are never logged or exposed to UI.
abstract final class SecureTokenKeys {
  static const accessToken = 'ngo_access_token';
  static const refreshToken = 'ngo_refresh_token';
  static const accessExpiresAtUtc = 'ngo_access_expires_at_utc';
  static const refreshExpiresAtUtc = 'ngo_refresh_expires_at_utc';
  static const cachedAuthUserJson = 'ngo_cached_auth_user_json';
}

/// In-memory representation of tokens loaded from secure storage.
final class StoredSessionTokens {
  const StoredSessionTokens({
    required this.accessToken,
    required this.refreshToken,
    this.accessExpiresAtUtc,
    this.refreshExpiresAtUtc,
  });

  final String accessToken;
  final String refreshToken;
  final DateTime? accessExpiresAtUtc;
  final DateTime? refreshExpiresAtUtc;
}

/// Persists access/refresh tokens and optional expiry metadata in secure storage only.
final class SecureTokenStorage {
  SecureTokenStorage({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<void> write(StoredSessionTokens tokens) async {
    await _storage.write(
      key: SecureTokenKeys.accessToken,
      value: tokens.accessToken,
    );
    await _storage.write(
      key: SecureTokenKeys.refreshToken,
      value: tokens.refreshToken,
    );
    await _storage.write(
      key: SecureTokenKeys.accessExpiresAtUtc,
      value: _encodeDate(tokens.accessExpiresAtUtc),
    );
    await _storage.write(
      key: SecureTokenKeys.refreshExpiresAtUtc,
      value: _encodeDate(tokens.refreshExpiresAtUtc),
    );
  }

  Future<StoredSessionTokens?> read() async {
    final access = await _storage.read(key: SecureTokenKeys.accessToken);
    final refresh = await _storage.read(key: SecureTokenKeys.refreshToken);
    if (access == null || refresh == null) {
      return null;
    }
    return StoredSessionTokens(
      accessToken: access,
      refreshToken: refresh,
      accessExpiresAtUtc: _decodeDate(
        await _storage.read(key: SecureTokenKeys.accessExpiresAtUtc),
      ),
      refreshExpiresAtUtc: _decodeDate(
        await _storage.read(key: SecureTokenKeys.refreshExpiresAtUtc),
      ),
    );
  }

  Future<String?> readAccessToken() async {
    return _storage.read(key: SecureTokenKeys.accessToken);
  }

  Future<String?> readRefreshToken() async {
    return _storage.read(key: SecureTokenKeys.refreshToken);
  }

  Future<void> clear() async {
    await _storage.delete(key: SecureTokenKeys.accessToken);
    await _storage.delete(key: SecureTokenKeys.refreshToken);
    await _storage.delete(key: SecureTokenKeys.accessExpiresAtUtc);
    await _storage.delete(key: SecureTokenKeys.refreshExpiresAtUtc);
    await _storage.delete(key: SecureTokenKeys.cachedAuthUserJson);
  }

  /// Cached domain user JSON for session restore (no passwords; tokens are separate).
  Future<void> writeCachedAuthUserJson(String json) async {
    await _storage.write(key: SecureTokenKeys.cachedAuthUserJson, value: json);
  }

  Future<String?> readCachedAuthUserJson() async {
    return _storage.read(key: SecureTokenKeys.cachedAuthUserJson);
  }

  String? _encodeDate(DateTime? value) {
    if (value == null) {
      return null;
    }
    return value.toUtc().toIso8601String();
  }

  DateTime? _decodeDate(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }
    return DateTime.tryParse(raw)?.toUtc();
  }
}
