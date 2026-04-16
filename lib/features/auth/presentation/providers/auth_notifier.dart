import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/restore_session_result.dart';
import '../state/auth_state.dart';
import 'auth_di.dart';

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState(phase: AuthPhase.unknown);
  }

  Future<void> restoreSession() async {
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref.read(restoreSessionUseCaseProvider).call();
    if (result.isFailure) {
      state = AuthState(
        phase: AuthPhase.unauthenticated,
        isLoading: false,
        lastErrorMessage: result.failureOrNull?.message,
      );
      return;
    }
    final outcome = result.valueOrNull!;
    switch (outcome) {
      case RestoreSessionNoSession():
        state = const AuthState(
          phase: AuthPhase.unauthenticated,
          isLoading: false,
        );
      case RestoreSessionActive(:final user):
        state = AuthState(
          phase: AuthPhase.authenticated,
          user: user,
          isLoading: false,
        );
    }
  }

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(loginUserUseCaseProvider)
        .call(email: email, password: password);
    if (result.isFailure) {
      state = state.copyWith(
        isLoading: false,
        lastErrorMessage: result.failureOrNull?.message,
      );
      return;
    }
    final user = result.valueOrNull!;
    state = AuthState(
      phase: AuthPhase.authenticated,
      user: user,
      isLoading: false,
    );
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(registerUserUseCaseProvider)
        .call(fullName: fullName, email: email, password: password);
    if (result.isFailure) {
      state = state.copyWith(
        isLoading: false,
        lastErrorMessage: result.failureOrNull?.message,
      );
      return;
    }
    final user = result.valueOrNull!;
    state = AuthState(
      phase: AuthPhase.authenticated,
      user: user,
      isLoading: false,
    );
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    await ref.read(logoutUserUseCaseProvider).call();
    state = const AuthState(phase: AuthPhase.unauthenticated, isLoading: false);
  }

  Future<void> refreshSession() async {
    final result = await ref.read(refreshSessionUseCaseProvider).call();
    if (result.isFailure) {
      state = AuthState(
        phase: AuthPhase.unauthenticated,
        lastErrorMessage: result.failureOrNull?.message,
      );
    }
  }

  void clearFormError() {
    state = state.copyWith(clearError: true);
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
