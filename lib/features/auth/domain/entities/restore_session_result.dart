import 'auth_user.dart';

/// Outcome of [RestoreSession] / repository restore.
sealed class RestoreSessionResult {
  const RestoreSessionResult();
}

/// No stored session or session cleared after failed validation.
final class RestoreSessionNoSession extends RestoreSessionResult {
  const RestoreSessionNoSession();
}

/// Tokens validated; user available for in-memory auth state.
final class RestoreSessionActive extends RestoreSessionResult {
  const RestoreSessionActive(this.user);

  final AuthUser user;
}
