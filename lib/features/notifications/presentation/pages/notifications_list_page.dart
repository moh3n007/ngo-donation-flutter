import 'package:flutter/material.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../widgets/notifications_list_view.dart';

/// Full-screen notifications list (opened from the home bell or elsewhere).
class NotificationsListPage extends StatelessWidget {
  const NotificationsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: Text(l10n.notificationsInboxTitle),
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      body: const NotificationsListView(),
    );
  }
}
