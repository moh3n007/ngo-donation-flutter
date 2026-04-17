import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/providers/auth_notifier.dart';
import '../../features/auth/presentation/state/auth_state.dart';
import '../../features/donor_profile/domain/donor_profile_completion.dart';
import '../../features/donor_profile/domain/entities/donor_profile_lookup.dart';
import '../../features/donor_profile/presentation/providers/donor_profile_providers.dart';
import '../shell/main_shell_tab_indices.dart';
import '../shell/main_shell_tab_provider.dart';
import 'app_session_phase.dart';
import 'app_session_state.dart';

class AppSessionNotifier extends Notifier<AppSessionState> {
  @override
  AppSessionState build() {
    return const AppSessionState(phase: AppSessionPhase.bootstrapping);
  }

  /// Cold start: restore tokens, then require donor profile before main app.
  Future<void> restoreOnLaunch() async {
    state = const AppSessionState(
      phase: AppSessionPhase.bootstrapping,
    );
    await ref.read(authNotifierProvider.notifier).restoreSession();
    final auth = ref.read(authNotifierProvider);
    if (auth.phase == AuthPhase.unauthenticated) {
      state = const AppSessionState(phase: AppSessionPhase.unauthenticated);
      return;
    }
    await _loadDonorProfileGate(_ProfileGateContext.coldStart);
  }

  /// After login/register succeeded and tokens are stored.
  Future<void> completeAfterSignIn() async {
    state = const AppSessionState(phase: AppSessionPhase.resolvingProfile);
    await _loadDonorProfileGate(_ProfileGateContext.afterSignIn);
  }

  Future<void> retrySessionGate() async {
    final phase = state.phase;
    if (phase == AppSessionPhase.bootstrapping) {
      await restoreOnLaunch();
      return;
    }
    if (phase == AppSessionPhase.resolvingProfile) {
      state = state.copyWith(clearSessionError: true);
      await _loadDonorProfileGate(_ProfileGateContext.afterSignIn);
    }
  }

  Future<void> logout() async {
    await ref.read(authNotifierProvider.notifier).logout();
    state = const AppSessionState(phase: AppSessionPhase.unauthenticated);
  }

  Future<void> _loadDonorProfileGate(_ProfileGateContext ctx) async {
    final result = await ref.read(getDonorProfileUseCaseProvider).call();
    if (result.isFailure) {
      final message = result.failureOrNull?.message ?? 'Unknown error';
      state = AppSessionState(
        phase: ctx == _ProfileGateContext.coldStart
            ? AppSessionPhase.bootstrapping
            : AppSessionPhase.resolvingProfile,
        sessionErrorMessage: message,
      );
      return;
    }
    final lookup = result.valueOrNull!;
    switch (lookup) {
      case DonorProfileFound(:final profile):
        if (isDonorProfileComplete(profile)) {
          state = const AppSessionState(phase: AppSessionPhase.ready);
          ref
              .read(mainShellTabIndexProvider.notifier)
              .setTab(MainShellTab.home);
        } else {
          state = AppSessionState(
            phase: AppSessionPhase.profileIncomplete,
            incompleteDonorProfile: profile,
          );
        }
      case DonorProfileMissing():
        state = const AppSessionState(phase: AppSessionPhase.profileRequired);
    }
  }
}

enum _ProfileGateContext { coldStart, afterSignIn }

final appSessionNotifierProvider =
    NotifierProvider<AppSessionNotifier, AppSessionState>(
  AppSessionNotifier.new,
);
