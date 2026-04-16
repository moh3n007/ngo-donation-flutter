import 'package:flutter/material.dart';

import 'localization/l10n/app_localizations.dart';
import 'theme/app_theme.dart';

/// Application root widget (routing expands in later phases).
class NgoDonationApp extends StatelessWidget {
  const NgoDonationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          return Scaffold(
            body: Center(
              child: Text(l10n.appTitle),
            ),
          );
        },
      ),
    );
  }
}
