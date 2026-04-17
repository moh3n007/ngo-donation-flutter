import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/result.dart';
import 'package:ngo_donation_app/core/error/failure.dart';
import 'package:ngo_donation_app/features/auth/domain/entities/auth_user.dart';
import 'package:ngo_donation_app/features/auth/domain/entities/restore_session_result.dart';
import 'package:ngo_donation_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:ngo_donation_app/features/auth/domain/usecases/login_user.dart';
import 'package:ngo_donation_app/features/auth/domain/usecases/logout_user.dart';
import 'package:ngo_donation_app/features/auth/domain/usecases/refresh_session.dart';
import 'package:ngo_donation_app/features/auth/domain/usecases/register_user.dart';
import 'package:ngo_donation_app/features/auth/domain/usecases/restore_session.dart';

final class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({
    this.loginResult,
    this.registerResult,
    this.refreshResult,
    this.logoutResult,
    this.restoreResult,
  });

  AppResult<AuthUser>? loginResult;
  AppResult<AuthUser>? registerResult;
  AppResult<void>? refreshResult;
  AppResult<void>? logoutResult;
  AppResult<RestoreSessionResult>? restoreResult;

  @override
  Future<AppResult<AuthUser>> login({
    required String email,
    required String password,
  }) async {
    return loginResult ?? const AppResult.ok(AuthUser(id: 1, fullName: 'U', email: 'u@u.com'));
  }

  @override
  Future<AppResult<AuthUser>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return registerResult ??
        AppResult.ok(AuthUser(id: 1, fullName: fullName, email: email));
  }

  @override
  Future<AppResult<void>> refreshSession() async {
    return refreshResult ?? const AppResult.ok(null);
  }

  @override
  Future<AppResult<void>> logout() async {
    return logoutResult ?? const AppResult.ok(null);
  }

  @override
  Future<AppResult<RestoreSessionResult>> restoreSession() async {
    return restoreResult ?? const AppResult.ok(RestoreSessionNoSession());
  }
}

void main() {
  test('LoginUser delegates to repository', () async {
    const user = AuthUser(id: 2, fullName: 'A', email: 'a@a.com');
    final uc = LoginUser(
      _FakeAuthRepository(
        loginResult: const AppResult.ok(user),
      ),
    );
    final r = await uc.call(email: 'a@a.com', password: 'x');
    expect(r.valueOrNull, user);
  });

  test('LoginUser propagates failure', () async {
    final uc = LoginUser(
      _FakeAuthRepository(
        loginResult: const AppResult.err(ClientFailure(message: 'bad')),
      ),
    );
    final r = await uc.call(email: 'a@a.com', password: 'x');
    expect(r.isFailure, isTrue);
  });

  test('RegisterUser delegates to repository', () async {
    final uc = RegisterUser(_FakeAuthRepository());
    final r = await uc.call(
      fullName: 'N',
      email: 'n@n.com',
      password: 'p',
    );
    expect(r.valueOrNull?.fullName, 'N');
    expect(r.valueOrNull?.email, 'n@n.com');
  });

  test('RefreshSession delegates to repository', () async {
    final uc = RefreshSession(
      _FakeAuthRepository(refreshResult: const AppResult.ok(null)),
    );
    final r = await uc.call();
    expect(r.isSuccess, isTrue);
  });

  test('LogoutUser delegates to repository', () async {
    final uc = LogoutUser(_FakeAuthRepository());
    final r = await uc.call();
    expect(r.isSuccess, isTrue);
  });

  test('RestoreSession returns active user', () async {
    const user = AuthUser(id: 1, fullName: 'U', email: 'u@u.com');
    final uc = RestoreSession(
      _FakeAuthRepository(
        restoreResult: AppResult.ok(RestoreSessionActive(user)),
      ),
    );
    final r = await uc.call();
    expect(r.valueOrNull, isA<RestoreSessionActive>());
    expect((r.valueOrNull as RestoreSessionActive).user, user);
  });
}
