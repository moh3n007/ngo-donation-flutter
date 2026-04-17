import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../features/auth/domain/entities/auth_user.dart';
import '../../../features/auth/presentation/providers/auth_notifier.dart';
import '../../../features/donations/presentation/screens/donation_detail_screen.dart';
import '../../../features/donations/presentation/widgets/donation_activity_card.dart';
import '../../../features/home/presentation/mappers/home_donation_card_view_model.dart';
import '../../../features/donor_profile/presentation/widgets/donor_profile_screen_decor.dart';
import '../../../features/home/presentation/models/home_dashboard_data.dart';
import '../../../features/home/presentation/providers/home_dashboard_provider.dart';
import '../../../features/home/presentation/providers/notification_unread_provider.dart';
import '../../../features/notifications/presentation/pages/notifications_list_page.dart';
import '../../localization/l10n/app_localizations.dart';
import '../../router.dart';
import '../main_shell_tab_indices.dart';
import '../main_shell_tab_provider.dart';
import '../tab_scroll_registry.dart';

/// Donor home: donation summary, recent donations & notifications.
class HomeTabScreen extends ConsumerStatefulWidget {
  const HomeTabScreen({super.key});

  @override
  ConsumerState<HomeTabScreen> createState() => _HomeTabScreenState();
}

class _HomeTabScreenState extends ConsumerState<HomeTabScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    TabScrollRegistry.register(MainShellTab.home, _scrollToTop);
  }

  @override
  void dispose() {
    TabScrollRegistry.unregister(MainShellTab.home);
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
      if (next == MainShellTab.home && prev != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToTop());
      }
    });
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topPad = MediaQuery.paddingOf(context).top;
    final dashboard = ref.watch(homeDashboardProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: donorProfilePageBackdrop(scheme),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, topPad + 8, 20, 12),
                child: const _HomeAppHeader(),
              ),
              Expanded(
                child: dashboard.when(
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 32),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  error: (Object? _, StackTrace? _) => _HomeError(
                    onRetry: () => ref.invalidate(homeDashboardProvider),
                  ),
                  data: (data) => RefreshIndicator(
                    color: scheme.primary,
                    onRefresh: () async {
                      ref.invalidate(homeDashboardProvider);
                      await ref.read(homeDashboardProvider.future);
                      await ref
                          .read(notificationUnreadProvider.notifier)
                          .refresh();
                    },
                    child: CustomScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      slivers: [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                            child: _HomeHeader(ref: ref),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                            child: Text(
                              AppLocalizations.of(context)!.homeSectionImpact,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: _ImpactCard(data: data),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
                            child: Text(
                              AppLocalizations.of(context)!.homeSectionActivity,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: _ActivityList(
                              data: data,
                              locale: Localizations.localeOf(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Top bar: screen title and notifications entry (not overlapping the hero card).
class _HomeAppHeader extends ConsumerWidget {
  const _HomeAppHeader();

  Future<void> _openInbox(BuildContext context, WidgetRef ref) async {
    // Root navigator: cover the whole shell (tabs + bottom bar) so notifications
    // is a separate full-screen flow, not a nested route under the Home tab.
    await Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: AppRoutes.notificationsList),
        builder: (context) => const NotificationsListPage(),
      ),
    );
    if (!context.mounted) {
      return;
    }
    await ref.read(notificationUnreadProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(notificationUnreadProvider);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          l10n.navHome,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        const Spacer(),
        Tooltip(
          message: l10n.homeNotificationIconTooltip,
          child: Material(
            elevation: 1.5,
            shadowColor: scheme.shadow.withValues(alpha: 0.18),
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              onTap: () => _openInbox(context, ref),
              borderRadius: BorderRadius.circular(18),
              child: Ink(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      scheme.primaryContainer.withValues(alpha: 0.75),
                      scheme.secondaryContainer.withValues(alpha: 0.35),
                    ],
                  ),
                  border: Border.all(
                    color: scheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                ),
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.notifications_rounded,
                        size: 26,
                        color: scheme.primary,
                      ),
                      if (hasUnread)
                        Positioned(
                          right: 9,
                          top: 9,
                          child: Container(
                            width: 11,
                            height: 11,
                            decoration: BoxDecoration(
                              color: scheme.error,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: scheme.surface,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: scheme.error.withValues(alpha: 0.5),
                                  blurRadius: 5,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final user = ref.watch(authNotifierProvider).user;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: donorProfileHeroCardGradient(scheme),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.07),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: donorProfileIconChipGradient(scheme),
              border: Border.all(
                color: scheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            child: Icon(
              Icons.waving_hand_rounded,
              size: 28,
              color: scheme.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeHeroGreeting(_displayFirstName(l10n, user)),
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.homeHeroTagline,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _displayFirstName(AppLocalizations l10n, AuthUser? user) {
  if (user == null) {
    return l10n.profileNameFallback;
  }
  final name = user.fullName.trim();
  if (name.isNotEmpty) {
    return name.split(RegExp(r'\s+')).first;
  }
  final email = user.email.trim();
  if (email.isEmpty) {
    return l10n.profileNameFallback;
  }
  final at = email.indexOf('@');
  return at > 0 ? email.substring(0, at) : email;
}

class _ImpactCard extends StatelessWidget {
  const _ImpactCard({required this.data});

  final HomeDashboardData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cashText = _formatCashLine(
      context,
      data.cashAmount,
      data.currencySymbol,
    );
    final inKindInventoryLineCount = data.inKindLines.length;
    final inKindValue = inKindInventoryLineCount > 0
        ? l10n.homeStatInKindQuantity(inKindInventoryLineCount)
        : l10n.homeStatInKindEmpty;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: donorProfilePanelGradient(scheme),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _StatBlock(
              label: l10n.homeStatCash,
              value: cashText.isEmpty ? l10n.homeStatCashEmpty : cashText,
              icon: Icons.payments_outlined,
              scheme: scheme,
              textTheme: textTheme,
              iconBackground: scheme.tertiaryContainer,
              iconForeground: scheme.onTertiaryContainer,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatBlock(
              label: l10n.homeStatInKind,
              value: inKindValue,
              icon: Icons.inventory_2_outlined,
              scheme: scheme,
              textTheme: textTheme,
              iconBackground: scheme.secondaryContainer,
              iconForeground: scheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  const _StatBlock({
    required this.label,
    required this.value,
    required this.icon,
    required this.scheme,
    required this.textTheme,
    required this.iconBackground,
    required this.iconForeground,
  });

  final String label;
  final String value;
  final IconData icon;
  final ColorScheme scheme;
  final TextTheme textTheme;
  final Color iconBackground;
  final Color iconForeground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: iconForeground),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

String _formatCashLine(BuildContext context, double? amount, String? currency) {
  if (amount == null) {
    return '';
  }
  final sym = currency ?? 'TRY';
  final locale = Localizations.localeOf(context).toString();
  try {
    return NumberFormat.currency(
      locale: locale,
      symbol: '$sym ',
      decimalDigits: 2,
    ).format(amount);
  } on Object {
    return '${amount.toStringAsFixed(2)} $sym';
  }
}

class _ActivityList extends ConsumerWidget {
  const _ActivityList({
    required this.data,
    required this.locale,
  });

  final HomeDashboardData data;
  final Locale locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final rows = data.recentDonations.take(5).toList();
    if (rows.isEmpty) {
      return Text(
        l10n.homeEmptyActivity,
        style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
      );
    }

    Future<void> openDetail(int id) async {
      final result = await Navigator.of(context).push<bool>(
        MaterialPageRoute<bool>(
          settings: const RouteSettings(name: AppRoutes.donationDetail),
          builder: (BuildContext context) => DonationDetailScreen(donationId: id),
        ),
      );
      if (result == true && context.mounted) {
        ref.invalidate(homeDashboardProvider);
      }
    }

    return Column(
      children: [
        ...rows.map((HomeDonationRaw r) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: DonationActivityCard(
              model: r.asDonationCardViewModel,
              localeName: locale.toString(),
              onTap: () => openDetail(r.id),
              showTrailingChevron: true,
            ),
          );
        }),
      ],
    );
  }
}

class _HomeError extends StatelessWidget {
  const _HomeError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 48, color: scheme.error),
            const SizedBox(height: 12),
            Text(
              l10n.homeLoadError,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: Text(l10n.homeRetry)),
          ],
        ),
      ),
    );
  }
}
