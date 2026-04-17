import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_snackbar.dart';
import '../../../features/auth/domain/entities/auth_user.dart';
import '../../../features/auth/presentation/providers/auth_notifier.dart';
import '../../../features/donor_profile/domain/entities/donor_profile_lookup.dart';
import '../../../features/donor_profile/presentation/providers/donor_profile_providers.dart';
import '../../../features/donor_profile/presentation/screens/edit_donor_profile_screen.dart';
import '../../localization/l10n/app_localizations.dart';
import '../../session/app_session_notifier.dart';
import '../../settings/locale_preference_notifier.dart';
import '../../settings/theme_mode_notifier.dart';

class ProfileTabScreen extends ConsumerWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final user = ref.watch(authNotifierProvider).user;
    final themeMode = ref.watch(themeModeProvider);
    final localePref = ref.watch(localePreferenceProvider);

    return Scaffold(
      backgroundColor: scheme.surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverAppBar.large(
                  pinned: true,
                  backgroundColor: scheme.surface,
                  surfaceTintColor: Colors.transparent,
                  title: Text(l10n.tabProfileTitle),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  sliver: SliverToBoxAdapter(
                    child: _ProfileHeaderCard(
                      user: user,
                      l10n: l10n,
                      scheme: scheme,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  sliver: SliverToBoxAdapter(
                    child: _SettingsCard(
                      scheme: scheme,
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          leading: Icon(
                            Icons.badge_outlined,
                            color: scheme.primary,
                          ),
                          title: Text(l10n.profileTileEditDonorProfile),
                          subtitle: Text(
                            l10n.profileTileEditDonorProfileSubtitle,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            color: scheme.onSurfaceVariant,
                          ),
                          onTap: () => _openEditDonorProfile(context, ref, l10n),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _SectionHeading(text: l10n.profileSectionPreferences),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverToBoxAdapter(
                    child: _SettingsCard(
                      scheme: scheme,
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          leading: Icon(
                            Icons.dark_mode_outlined,
                            color: scheme.primary,
                          ),
                          title: Text(l10n.profileTileTheme),
                          subtitle: Text(
                            _themeModeLabel(l10n, themeMode),
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            color: scheme.onSurfaceVariant,
                          ),
                          onTap: () => _showThemeSheet(context, ref),
                        ),
                        Divider(height: 1, color: scheme.outlineVariant),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          leading: Icon(
                            Icons.language_outlined,
                            color: scheme.primary,
                          ),
                          title: Text(l10n.profileTileLanguage),
                          subtitle: Text(
                            _localeLabel(l10n, localePref),
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            color: scheme.onSurfaceVariant,
                          ),
                          onTap: () => _showLanguageSheet(context, ref),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: scheme.surface,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Divider(height: 1, color: scheme.outlineVariant),
                    const SizedBox(height: 12),
                    Text(
                      l10n.profileSectionAccount,
                      style: textTheme.titleSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.profileSignOutSubtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: scheme.error,
                        side: BorderSide(color: scheme.outlineVariant),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        ref.read(appSessionNotifierProvider.notifier).logout();
                      },
                      icon: const Icon(Icons.logout_rounded),
                      label: Text(l10n.authLogoutTooltip),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _themeModeLabel(AppLocalizations l10n, ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => l10n.profileThemeSystem,
      ThemeMode.light => l10n.profileThemeLight,
      ThemeMode.dark => l10n.profileThemeDark,
    };
  }

  static Future<void> _openEditDonorProfile(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final result = await ref.read(getDonorProfileUseCaseProvider).call();
    if (!context.mounted) {
      return;
    }
    if (result.isFailure) {
      showAppSnackBar(
        context,
        result.failureOrNull?.message ?? l10n.donorProfileLoadError,
        kind: AppSnackKind.error,
      );
      return;
    }
    final lookup = result.valueOrNull!;
    switch (lookup) {
      case DonorProfileMissing():
        showAppSnackBar(
          context,
          l10n.donorProfileLoadError,
          kind: AppSnackKind.error,
        );
        return;
      case DonorProfileFound(:final profile):
        await Navigator.of(context).push<void>(
          MaterialPageRoute<void>(
            builder: (ctx) => EditDonorProfileScreen(
              initialProfile: profile,
              forbidExit: false,
              onSuccess: () async {
                if (ctx.mounted) {
                  Navigator.of(ctx).pop();
                }
                if (context.mounted) {
                  showAppSnackBar(
                    context,
                    l10n.donorProfileEditSuccess,
                    kind: AppSnackKind.success,
                  );
                }
              },
            ),
          ),
        );
    }
  }

  static String _localeLabel(AppLocalizations l10n, Locale? locale) {
    if (locale == null) {
      return l10n.profileLanguageSystem;
    }
    return switch (locale.languageCode) {
      'tr' => l10n.profileLanguageTurkish,
      _ => l10n.profileLanguageEnglish,
    };
  }

  static Future<void> _showThemeSheet(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.read(themeModeProvider);
    final scheme = Theme.of(context).colorScheme;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: false,
      builder: (BuildContext ctx) {
        Future<void> pick(ThemeMode mode) async {
          await ref.read(themeModeProvider.notifier).setThemeMode(mode);
          if (ctx.mounted) {
            Navigator.of(ctx).pop();
          }
        }

        Widget? check(ThemeMode mode) {
          return current == mode
              ? Icon(Icons.check_rounded, color: scheme.primary)
              : null;
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
                  child: Text(
                    l10n.profileBottomSheetChooseTheme,
                    style: Theme.of(ctx).textTheme.titleMedium,
                  ),
                ),
                ListTile(
                  title: Text(l10n.profileThemeSystem),
                  trailing: check(ThemeMode.system),
                  onTap: () => pick(ThemeMode.system),
                ),
                ListTile(
                  title: Text(l10n.profileThemeLight),
                  trailing: check(ThemeMode.light),
                  onTap: () => pick(ThemeMode.light),
                ),
                ListTile(
                  title: Text(l10n.profileThemeDark),
                  trailing: check(ThemeMode.dark),
                  onTap: () => pick(ThemeMode.dark),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> _showLanguageSheet(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.read(localePreferenceProvider);
    final scheme = Theme.of(context).colorScheme;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext ctx) {
        bool matches(Locale? a, Locale? b) {
          if (a == null && b == null) {
            return true;
          }
          if (a == null || b == null) {
            return false;
          }
          return a.languageCode == b.languageCode;
        }

        Future<void> pick(Locale? locale) async {
          await ref.read(localePreferenceProvider.notifier).setLocale(locale);
          if (ctx.mounted) {
            Navigator.of(ctx).pop();
          }
        }

        Widget? check(Locale? option) {
          return matches(current, option)
              ? Icon(Icons.check_rounded, color: scheme.primary)
              : null;
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
                  child: Text(
                    l10n.profileBottomSheetChooseLanguage,
                    style: Theme.of(ctx).textTheme.titleMedium,
                  ),
                ),
                ListTile(
                  title: Text(l10n.profileLanguageSystem),
                  trailing: check(null),
                  onTap: () => pick(null),
                ),
                ListTile(
                  title: Text(l10n.profileLanguageEnglish),
                  trailing: check(const Locale('en')),
                  onTap: () => pick(const Locale('en')),
                ),
                ListTile(
                  title: Text(l10n.profileLanguageTurkish),
                  trailing: check(const Locale('tr')),
                  onTap: () => pick(const Locale('tr')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({
    required this.user,
    required this.l10n,
    required this.scheme,
  });

  final AuthUser? user;
  final AppLocalizations l10n;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final name = (user?.fullName.trim().isNotEmpty ?? false)
        ? user!.fullName.trim()
        : l10n.profileNameFallback;
    final email = user?.email ?? '—';
    final initials = _initialsFromUser(user);

    return Card(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: scheme.primaryContainer,
              foregroundColor: scheme.onPrimaryContainer,
              child: Text(
                initials,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.profileAccountEmailLabel,
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _initialsFromUser(AuthUser? user) {
    if (user?.fullName.trim().isNotEmpty ?? false) {
      final parts = user!.fullName.trim().split(RegExp(r'\s+'));
      if (parts.length >= 2) {
        final a = parts.first.isNotEmpty ? parts.first[0] : '';
        final b = parts.last.isNotEmpty ? parts.last[0] : '';
        return ('$a$b').toUpperCase();
      }
      final w = parts.first;
      if (w.length >= 2) {
        return w.substring(0, 2).toUpperCase();
      }
      if (w.isNotEmpty) {
        return w[0].toUpperCase();
      }
    }
    final email = user?.email;
    if (email != null && email.isNotEmpty) {
      return email.substring(0, 1).toUpperCase();
    }
    return '?';
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.scheme, required this.children});

  final ColorScheme scheme;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}
