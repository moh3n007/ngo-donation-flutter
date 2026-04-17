import '../../features/donor_profile/domain/entities/donor_profile.dart';
import 'app_session_phase.dart';

final class AppSessionState {
  const AppSessionState({
    required this.phase,
    this.sessionErrorMessage,
    this.incompleteDonorProfile,
  });

  final AppSessionPhase phase;

  /// Recoverable error while loading profile (splash or post sign-in gate).
  final String? sessionErrorMessage;

  /// Set when [phase] is [AppSessionPhase.profileIncomplete] (existing profile missing required fields).
  final DonorProfile? incompleteDonorProfile;

  AppSessionState copyWith({
    AppSessionPhase? phase,
    String? sessionErrorMessage,
    bool clearSessionError = false,
    DonorProfile? incompleteDonorProfile,
    bool clearIncompleteDonorProfile = false,
  }) {
    return AppSessionState(
      phase: phase ?? this.phase,
      sessionErrorMessage: clearSessionError
          ? null
          : (sessionErrorMessage ?? this.sessionErrorMessage),
      incompleteDonorProfile: clearIncompleteDonorProfile
          ? null
          : (incompleteDonorProfile ?? this.incompleteDonorProfile),
    );
  }
}
