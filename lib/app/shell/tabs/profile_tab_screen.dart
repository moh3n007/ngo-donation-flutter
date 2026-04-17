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
import '../main_shell_tab_indices.dart';
import '../main_shell_tab_provider.dart';
import '../tab_scroll_registry.dart';

class ProfileTabScreen extends ConsumerStatefulWidget {
  const ProfileTabScreen({super.key});

  @override
  ConsumerState<ProfileTabScreen> createState() => _ProfileTabScreenState();
}

class _ProfileTabScreenState extends ConsumerState<ProfileTabScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    TabScrollRegistry.register(MainShellTab.profile, _scrollToTop);
  }

  @override
  void dispose() {
    TabScrollRegistry.unregister(MainShellTab.profile);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(mainShellTabIndexProvider, (int? prev, int next) {
      if (next == MainShellTab.profile && prev != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToTop());
      }
    });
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
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                      child: Text(
                        l10n.tabProfileTitle,
                        style: textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  sliver: SliverToBoxAdapter(
                    child: _ProfileHeaderCard(
                      user: user,
                      l10n: l10n,
                      scheme: scheme,
                      textTheme: textTheme,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  sliver: SliverToBoxAdapter(
                    child: _SettingsCard(
                      scheme: scheme,
                      child: _ProfileMenuTile(
                        scheme: scheme,
                        textTheme: textTheme,
                        icon: Icons.badge_outlined,
                        title: l10n.profileTileEditDonorProfile,
                        subtitle: l10n.profileTileEditDonorProfileSubtitle,
                        onTap: () => _openEditDonorProfile(context, ref, l10n),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _SectionHeading(text: l10n.profileSectionPreferences),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  sliver: SliverToBoxAdapter(
                    child: _SettingsCard(
                      scheme: scheme,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ProfileMenuTile(
                            scheme: scheme,
                            textTheme: textTheme,
                            icon: Icons.dark_mode_outlined,
                            title: l10n.profileTileTheme,
                            subtitle: _themeModeLabel(l10n, themeMode),
                            onTap: () => _showThemeSheet(context, ref),
                            showDividerBelow: true,
                          ),
                          _ProfileMenuTile(
                            scheme: scheme,
                            textTheme: textTheme,
                            icon: Icons.language_outlined,
                            title: l10n.profileTileLanguage,
                            subtitle: _localeLabel(l10n, localePref),
                            onTap: () => _showLanguageSheet(context, ref),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: FilledButton.tonal(
                style: FilledButton.styleFrom(
                  foregroundColor: scheme.error,
                  backgroundColor: scheme.errorContainer.withValues(
                    alpha: 0.35,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  ref.read(appSessionNotifierProvider.notifier).logout();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.logout_rounded, color: scheme.error, size: 22),
                    const SizedBox(width: 10),
                    Text(
                      l10n.authLogoutTooltip,
                      style: textTheme.titleSmall?.copyWith(
                        color: scheme.error,
                        fontWeight: FontWeight.w600,
                      ),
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

  static Future<void> _showThemeSheet(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.read(themeModeProvider);
    final scheme = Theme.of(context).colorScheme;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: scheme.surfaceContainerHigh,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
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
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                  child: Text(
                    l10n.profileBottomSheetChooseTheme,
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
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
      backgroundColor: scheme.surfaceContainerHigh,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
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
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                  child: Text(
                    l10n.profileBottomSheetChooseLanguage,
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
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
    required this.textTheme,
  });

  final AuthUser? user;
  final AppLocalizations l10n;
  final ColorScheme scheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final name = (user?.fullName.trim().isNotEmpty ?? false)
        ? user!.fullName.trim()
        : l10n.profileNameFallback;
    final email = user?.email ?? '—';
    final initials = _initialsFromUser(user);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.45),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primaryContainer.withValues(alpha: 0.45),
            scheme.surfaceContainerLow,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    scheme.primary.withValues(alpha: 0.85),
                    scheme.tertiary.withValues(alpha: 0.75),
                  ],
                ),
              ),
              child: CircleAvatar(
                radius: 34,
                backgroundColor: scheme.surface,
                child: CircleAvatar(
                  radius: 31,
                  backgroundColor: scheme.primaryContainer,
                  foregroundColor: scheme.onPrimaryContainer,
                  child: Text(
                    initials,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.25,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.mail_outline_rounded,
                          size: 16,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.profileAccountEmailLabel,
                              style: textTheme.labelMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                                letterSpacing: 0.15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              email,
                              style: textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurface,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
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
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.scheme, required this.child});

  final ColorScheme scheme;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: scheme.surfaceContainerLow,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.scheme,
    required this.textTheme,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.showDividerBelow = false,
  });

  final ColorScheme scheme;
  final TextTheme textTheme;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool showDividerBelow;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: scheme.primaryContainer.withValues(alpha: 0.55),
                    ),
                    child: Icon(icon, color: scheme.primary, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.8),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (showDividerBelow)
          Divider(
            height: 1,
            thickness: 1,
            indent: 76,
            endIndent: 16,
            color: scheme.outlineVariant.withValues(alpha: 0.45),
          ),
      ],
    );
  }
}
