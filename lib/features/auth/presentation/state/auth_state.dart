import '../../domain/entities/auth_user.dart';

enum AuthPhase {
  /// Initial / session restore not finished.
  unknown,

  /// No valid session.
  unauthenticated,

  /// Access + refresh tokens valid (restore or login/register succeeded).
  authenticated,
}

final class AuthState {
  const AuthState({
    required this.phase,
    this.user,
    this.isLoading = false,
    this.lastErrorMessage,
  });

  final AuthPhase phase;
  final AuthUser? user;
  final bool isLoading;
  final String? lastErrorMessage;

  AuthState copyWith({
    AuthPhase? phase,
    AuthUser? user,
    bool? isLoading,
    String? lastErrorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      phase: phase ?? this.phase,
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      lastErrorMessage: clearError
          ? null
          : (lastErrorMessage ?? this.lastErrorMessage),
    );
  }
}
