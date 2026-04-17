import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/donor_profile/presentation/screens/create_donor_profile_screen.dart';
import '../features/donor_profile/presentation/screens/edit_donor_profile_screen.dart';
import 'localization/l10n/app_localizations.dart';
import 'session/app_session_notifier.dart';
import 'session/app_session_phase.dart';
import 'settings/locale_preference_notifier.dart';
import 'settings/theme_mode_notifier.dart';
import 'shell/main_shell_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/auth_flow_shell.dart';
import 'widgets/session_gate_screen.dart';

class NgoDonationApp extends ConsumerStatefulWidget {
  const NgoDonationApp({super.key});

  @override
  ConsumerState<NgoDonationApp> createState() => _NgoDonationAppState();
}

class _NgoDonationAppState extends ConsumerState<NgoDonationApp> {
  var _didScheduleBootstrap = false;

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(appSessionNotifierProvider);

    if (session.phase == AppSessionPhase.bootstrapping &&
        session.sessionErrorMessage == null &&
        !_didScheduleBootstrap) {
      _didScheduleBootstrap = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(appSessionNotifierProvider.notifier).restoreOnLaunch();
      });
    }

    final sessionNotifier = ref.read(appSessionNotifierProvider.notifier);

    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeProvider),
      locale: ref.watch(localePreferenceProvider),
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (BuildContext innerContext) {
          final l10n = AppLocalizations.of(innerContext)!;
          return switch (session.phase) {
            AppSessionPhase.bootstrapping => SessionGateScreen(
                showLoading: session.sessionErrorMessage == null,
                errorMessage: session.sessionErrorMessage,
                onRetry: session.sessionErrorMessage != null
                    ? sessionNotifier.retrySessionGate
                    : null,
              ),
            AppSessionPhase.unauthenticated => const AuthFlowShell(),
            AppSessionPhase.resolvingProfile => SessionGateScreen(
                showLoading: session.sessionErrorMessage == null,
                errorMessage: session.sessionErrorMessage,
                onRetry: session.sessionErrorMessage != null
                    ? sessionNotifier.retrySessionGate
                    : null,
              ),
            AppSessionPhase.profileRequired => CreateDonorProfileScreen(
                onProfileCreated: () => ref
                    .read(appSessionNotifierProvider.notifier)
                    .completeAfterSignIn(),
              ),
            AppSessionPhase.profileIncomplete =>
              switch (session.incompleteDonorProfile) {
                null => SessionGateScreen(
                    showLoading: false,
                    errorMessage:
                        session.sessionErrorMessage ?? l10n.donorProfileLoadError,
                    onRetry: sessionNotifier.completeAfterSignIn,
                  ),
                final profile => EditDonorProfileScreen(
                    initialProfile: profile,
                    forbidExit: true,
                    onSuccess: () async {
                      await ref
                          .read(appSessionNotifierProvider.notifier)
                          .completeAfterSignIn();
                    },
                  ),
              },
            AppSessionPhase.ready => const MainShellScreen(),
          };
        },
      ),
    );
  }
}
