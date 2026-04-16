import '../../../../core/domain/result.dart';
import '../entities/auth_user.dart';
import '../entities/restore_session_result.dart';

abstract interface class AuthRepository {
  Future<AppResult<AuthUser>> login({
    required String email,
    required String password,
  });

  Future<AppResult<AuthUser>> register({
    required String fullName,
    required String email,
    required String password,
  });

  /// Uses refresh token via [AuthTokenRefresher]; updates cached user when API returns it.
  Future<AppResult<void>> refreshSession();

  Future<AppResult<void>> logout();

  Future<AppResult<RestoreSessionResult>> restoreSession();
}
