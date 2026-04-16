import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/domain/result.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/auth_token_refresher.dart';
import '../../../../core/storage/secure_token_storage.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/restore_session_result.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../mappers/auth_response_tokens.dart';
import '../mappers/auth_user_mapper.dart';

final class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required SecureTokenStorage tokenStorage,
    required AuthTokenRefresher tokenRefresher,
    required AuthUserMapper userMapper,
  }) : _remote = remote,
       _tokenStorage = tokenStorage,
       _tokenRefresher = tokenRefresher,
       _userMapper = userMapper;

  final AuthRemoteDataSource _remote;
  final SecureTokenStorage _tokenStorage;
  final AuthTokenRefresher _tokenRefresher;
  final AuthUserMapper _userMapper;

  @override
  Future<AppResult<AuthUser>> login({
    required String email,
    required String password,
  }) {
    return _guardAuthUser(() async {
      final dto = await _remote.login(email: email, password: password);
      return _finishAuthResponse(dto);
    });
  }

  @override
  Future<AppResult<AuthUser>> register({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _guardAuthUser(() async {
      final dto = await _remote.register(
        fullName: fullName,
        email: email,
        password: password,
      );
      return _finishAuthResponse(dto);
    });
  }

  @override
  Future<AppResult<void>> refreshSession() async {
    try {
      final dto = await _tokenRefresher.refreshAndPersist();
      await _persistUserFromAuthResponse(dto);
      return const AppResult.ok(null);
    } on Failure catch (e) {
      return AppResult.err(e);
    }
  }

  @override
  Future<AppResult<void>> logout() async {
    await _tokenStorage.clear();
    return const AppResult.ok(null);
  }

  @override
  Future<AppResult<RestoreSessionResult>> restoreSession() async {
    final tokens = await _tokenStorage.read();
    if (tokens == null) {
      return const AppResult.ok(RestoreSessionNoSession());
    }
    try {
      final dto = await _tokenRefresher.refreshAndPersist();
      final user = await _resolveUserAfterAuthResponse(dto);
      if (user == null) {
        await _tokenStorage.clear();
        return const AppResult.ok(RestoreSessionNoSession());
      }
      return AppResult.ok(RestoreSessionActive(user));
    } on Failure catch (e) {
      await _tokenStorage.clear();
      return AppResult.err(e);
    }
  }

  Future<AppResult<AuthUser>> _guardAuthUser(
    Future<AuthUser> Function() run,
  ) async {
    try {
      return AppResult.ok(await run());
    } on Failure catch (e) {
      return AppResult.err(e);
    }
  }

  Future<AuthUser> _finishAuthResponse(AuthResponseDto dto) async {
    final tokens = storedTokensFromAuthResponse(dto);
    await _tokenStorage.write(tokens);
    final user = await _resolveUserAfterAuthResponse(dto);
    if (user == null) {
      throw const ClientFailure(message: 'Auth response missing user');
    }
    await _tokenStorage.writeCachedAuthUserJson(user.toJsonString());
    return user;
  }

  Future<void> _persistUserFromAuthResponse(AuthResponseDto dto) async {
    final user = await _resolveUserAfterAuthResponse(dto);
    if (user != null) {
      await _tokenStorage.writeCachedAuthUserJson(user.toJsonString());
    }
  }

  Future<AuthUser?> _resolveUserAfterAuthResponse(AuthResponseDto dto) async {
    final u = dto.user;
    if (u != null) {
      return _userMapper.map(u);
    }
    return AuthUser.tryParseJsonString(
      await _tokenStorage.readCachedAuthUserJson(),
    );
  }
}
