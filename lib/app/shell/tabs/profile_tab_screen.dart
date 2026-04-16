import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../features/auth/presentation/providers/auth_notifier.dart';
import '../../localization/l10n/app_localizations.dart';
import '../../session/app_session_notifier.dart';

class ProfileTabScreen extends ConsumerWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final email = ref.watch(authNotifierProvider).user?.email;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabProfileTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (email != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.profileAccountEmailLabel),
              subtitle: Text(email),
            ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              ref.read(appSessionNotifierProvider.notifier).logout();
            },
            icon: const Icon(Icons.logout),
            label: Text(l10n.authLogoutTooltip),
          ),
        ],
      ),
    );
  }
}
