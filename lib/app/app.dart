import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/presentation/providers/auth_notifier.dart';
import '../features/auth/presentation/screens/auth_flow_screen.dart';
import '../features/auth/presentation/screens/session_splash_screen.dart';
import '../features/auth/presentation/state/auth_state.dart';
import 'home/home_screen.dart';
import 'localization/l10n/app_localizations.dart';
import 'theme/app_theme.dart';

class NgoDonationApp extends ConsumerWidget {
  const NgoDonationApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phase = ref.watch(authNotifierProvider.select((s) => s.phase));

    final Widget home = switch (phase) {
      AuthPhase.unknown => const SessionSplashScreen(),
      AuthPhase.unauthenticated => const AuthFlowScreen(),
      AuthPhase.authenticated => const HomeScreen(),
    };

    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    );
  }
}
