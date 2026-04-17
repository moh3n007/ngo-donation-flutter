import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/widgets.dart';
import '../../../features/donations/presentation/providers/donation_notifier.dart';
import '../../../features/donations/presentation/screens/create_donation_screen.dart';
import '../../../features/donations/presentation/screens/donation_detail_screen.dart';
import '../../../features/donations/presentation/state/donation_state.dart';
import '../../../features/donations/presentation/widgets/donation_list_tile.dart';
import '../../../features/donations/presentation/widgets/donations_summary_card.dart';
import '../../localization/l10n/app_localizations.dart';
import '../../router.dart';
import '../main_shell_tab_indices.dart';
import '../main_shell_tab_provider.dart';
import '../tab_scroll_registry.dart';
import '../widgets/shell_tab_app_bar_title.dart';

class DonationsTabScreen extends ConsumerStatefulWidget {
  const DonationsTabScreen({super.key});

  @override
  ConsumerState<DonationsTabScreen> createState() => _DonationsTabScreenState();
}

class _DonationsTabScreenState extends ConsumerState<DonationsTabScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    TabScrollRegistry.register(MainShellTab.donations, _scrollToTop);
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(donationNotifierProvider.notifier).refresh());
    });
  }

  @override
  void dispose() {
    TabScrollRegistry.unregister(MainShellTab.donations);
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 240) {
      unawaited(ref.read(donationNotifierProvider.notifier).loadMore());
    }
  }

  Future<void> _openDetail(int id) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: AppRoutes.donationDetail),
        builder: (BuildContext context) => DonationDetailScreen(donationId: id),
      ),
    );
    if (result == true && mounted) {
      await ref.read(donationNotifierProvider.notifier).refresh();
    }
  }

  Future<void> _openCreate() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: AppRoutes.donationCreate),
        builder: (BuildContext context) => const CreateDonationScreen(),
      ),
    );
    if (result == true && mounted) {
      await ref.read(donationNotifierProvider.notifier).refresh();
    }
  }

  Future<void> _showFilterSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.read(donationNotifierProvider);
    var status = state.statusFilter;
    var type = state.typeFilter;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: StatefulBuilder(
            builder: (BuildContext context, void Function(void Function()) setLocal) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.donationFilterSheetTitle,
                      style: Theme.of(
                        sheetContext,
                      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.donationFilterStatusHeading,
                      style: Theme.of(
                        sheetContext,
                      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: DonationStatusFilter.values.map((DonationStatusFilter s) {
                        final selected = status == s;
                        return FilterChip(
                          label: Text(_statusLabel(l10n, s)),
                          selected: selected,
                          onSelected: (_) {
                            setLocal(() {
                              status = s;
                            });
                          },
                          selectedColor: scheme.secondaryContainer.withValues(
                            alpha: 0.45,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.donationFilterTypeHeading,
                      style: Theme.of(
                        sheetContext,
                      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: DonationTypeFilter.values.map((DonationTypeFilter t) {
                        final selected = type == t;
                        return FilterChip(
                          label: Text(_typeLabel(l10n, t)),
                          selected: selected,
                          onSelected: (_) {
                            setLocal(() {
                              type = t;
                            });
                          },
                          selectedColor: scheme.secondaryContainer.withValues(
                            alpha: 0.45,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () async {
                        Navigator.of(sheetContext).pop();
                        await ref.read(donationNotifierProvider.notifier).applyFilters(
                              status: status,
                              type: type,
                            );
                      },
                      child: Text(l10n.donationFilterApply),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  static String _statusLabel(AppLocalizations l10n, DonationStatusFilter s) {
    switch (s) {
      case DonationStatusFilter.all:
        return l10n.donationFilterAll;
      case DonationStatusFilter.pending:
        return l10n.donationFilterPending;
      case DonationStatusFilter.verified:
        return l10n.donationFilterVerified;
      case DonationStatusFilter.rejected:
        return l10n.donationFilterRejected;
    }
  }

  static String _typeLabel(AppLocalizations l10n, DonationTypeFilter t) {
    switch (t) {
      case DonationTypeFilter.all:
        return l10n.donationFilterAll;
      case DonationTypeFilter.cash:
        return l10n.donationFilterCash;
      case DonationTypeFilter.inKind:
        return l10n.donationFilterInKind;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(mainShellTabIndexProvider, (int? prev, int next) {
      if (next == MainShellTab.donations && prev != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToTop());
      }
    });
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(donationNotifierProvider);
    final notifier = ref.read(donationNotifierProvider.notifier);
    final localeName = Localizations.localeOf(context).toString();

    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surfaceContainer,
      appBar: AppBar(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        title: ShellTabAppBarTitle(
          icon: Icons.volunteer_activism_rounded,
          title: l10n.tabDonationsTitle,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: IconButton(
              tooltip: l10n.donationFilterAction,
              style: IconButton.styleFrom(
                backgroundColor: scheme.secondaryContainer.withValues(alpha: 0.85),
                foregroundColor: scheme.onSecondaryContainer,
              ),
              onPressed: () => unawaited(_showFilterSheet()),
              icon: const Icon(Icons.filter_list_rounded),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.donationFABTooltip,
        backgroundColor: scheme.tertiaryContainer,
        foregroundColor: scheme.onTertiaryContainer,
        onPressed: () => unawaited(_openCreate()),
        child: const Icon(Icons.add_rounded),
      ),
      body: RefreshIndicator(
        color: scheme.primary,
        onRefresh: () => notifier.refresh(),
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: DonationsSummaryCard(
                  summary: state.summary,
                  localeName: localeName,
                  loading: state.isSummaryLoading,
                ),
              ),
            ),
            ..._donationContentSlivers(
              context,
              state: state,
              notifier: notifier,
              localeName: localeName,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _donationContentSlivers(
    BuildContext context, {
    required DonationState state,
    required DonationNotifier notifier,
    required String localeName,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (state.isLoading && state.items.isEmpty) {
      return [
        const SliverFillRemaining(
          hasScrollBody: false,
          child: AppLoadingBody(message: null),
        ),
      ];
    }

    if (state.phase == DonationPhase.error && state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppErrorState(
            message: state.errorMessage?.trim().isNotEmpty == true
                ? state.errorMessage!.trim()
                : l10n.donationListLoadError,
            retryLabel: l10n.homeRetry,
            onRetry: () => notifier.refresh(),
          ),
        ),
      ];
    }

    if (state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppEmptyState(
            title: l10n.donationListEmptyTitle,
            message: l10n.donationListEmpty,
            icon: Icons.volunteer_activism_outlined,
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (BuildContext context, int index) {
              if (index >= state.items.length) {
                return state.isLoadingMore
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: AppLoadingIndicator()),
                      )
                    : const SizedBox.shrink();
              }
              final item = state.items[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DonationListTile(
                  item: item,
                  localeName: localeName,
                  onTap: () => unawaited(_openDetail(item.id)),
                ),
              );
            },
            childCount: state.items.length + (state.isLoadingMore ? 1 : 0),
          ),
        ),
      ),
    ];
  }
}
