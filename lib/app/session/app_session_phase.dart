/// High-level app routing phase (auth + donor profile gate + main shell).
enum AppSessionPhase {
  /// Cold start: restoring session and/or loading profile.
  bootstrapping,

  /// No session; show auth flow only.
  unauthenticated,

  /// Signed in; determining donor profile (between auth and main shell).
  resolvingProfile,

  /// Authenticated but donor profile missing; must create profile.
  profileRequired,

  /// Profile exists but fails app completeness rules (e.g. missing phone); must edit.
  profileIncomplete,

  /// Donor profile OK; main app shell.
  ready,
}
