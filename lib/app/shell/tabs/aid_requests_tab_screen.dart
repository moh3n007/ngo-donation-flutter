import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/widgets.dart';
import '../../../features/aid_request/presentation/providers/aid_requests_notifier.dart';
import '../../../features/aid_request/presentation/state/aid_requests_state.dart';
import '../../../features/aid_request/presentation/widgets/aid_request_list_tile.dart';
import '../../localization/l10n/app_localizations.dart';
import '../main_shell_tab_indices.dart';
import '../main_shell_tab_provider.dart';
import '../tab_scroll_registry.dart';
import '../widgets/shell_tab_app_bar_title.dart';

class AidRequestsTabScreen extends ConsumerStatefulWidget {
  const AidRequestsTabScreen({super.key});

  @override
  ConsumerState<AidRequestsTabScreen> createState() =>
      _AidRequestsTabScreenState();
}

class _AidRequestsTabScreenState extends ConsumerState<AidRequestsTabScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;

  void _onSearchControllerChanged() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    TabScrollRegistry.register(MainShellTab.aidRequests, _scrollToTop);
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchControllerChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(aidRequestsNotifierProvider.notifier).refresh());
    });
  }

  @override
  void dispose() {
    TabScrollRegistry.unregister(MainShellTab.aidRequests);
    _searchDebounce?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.removeListener(_onSearchControllerChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 240) {
      unawaited(ref.read(aidRequestsNotifierProvider.notifier).loadMore());
    }
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      unawaited(
        ref.read(aidRequestsNotifierProvider.notifier).applySearch(value),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(mainShellTabIndexProvider, (int? prev, int next) {
      if (next == MainShellTab.aidRequests && prev != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToTop());
      }
    });
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final localeName = Localizations.localeOf(context).toString();
    final state = ref.watch(aidRequestsNotifierProvider);
    final notifier = ref.read(aidRequestsNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: scheme.surfaceContainer,
      appBar: AppBar(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        title: ShellTabAppBarTitle(
          icon: Icons.campaign_rounded,
          title: l10n.tabAidRequestsTitle,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.aidRequestsSearchHint,
                prefixIcon: Icon(Icons.search_rounded, color: scheme.primary),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).cancelButtonLabel,
                        onPressed: () {
                          _searchController.clear();
                          unawaited(notifier.applySearch(''));
                        },
                        icon: Icon(Icons.clear_rounded, color: scheme.outline),
                      ),
              ),
            ),
          ),
          Expanded(
            child: _buildBody(
              context,
              localeName: localeName,
              state: state,
              notifier: notifier,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required String localeName,
    required AidRequestsState state,
    required AidRequestsNotifier notifier,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    if (state.isLoading && state.items.isEmpty) {
      return const AppLoadingBody(message: null);
    }

    if (state.phase == AidRequestsPhase.error && state.items.isEmpty) {
      return AppErrorState(
        message: state.errorMessage?.trim().isNotEmpty == true
            ? state.errorMessage!.trim()
            : l10n.aidRequestsLoadError,
        retryLabel: l10n.homeRetry,
        onRetry: () => notifier.refresh(),
      );
    }

    if (state.items.isEmpty) {
      return AppEmptyState(
        title: l10n.aidRequestsEmptyTitle,
        message: l10n.aidRequestsEmpty,
        icon: Icons.campaign_outlined,
      );
    }

    return RefreshIndicator(
      color: scheme.primary,
      onRefresh: () => notifier.refresh(),
      child: CustomScrollView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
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
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AidRequestListTile(
                      item: state.items[index],
                      localeName: localeName,
                      missingTitleFallback: l10n.aidRequestsItemFallback,
                    ),
                  );
                },
                childCount: state.items.length + (state.isLoadingMore ? 1 : 0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
