import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/widgets.dart';
import '../../../features/inventory/domain/entities/inventory_list_sort.dart';
import '../../../features/inventory/presentation/providers/inventory_notifier.dart';
import '../../../features/donations/presentation/screens/create_donation_screen.dart';
import '../../../features/inventory/domain/entities/inventory_item.dart';
import '../../../features/inventory/presentation/state/inventory_state.dart';
import '../../../features/inventory/presentation/widgets/inventory_list_tile.dart';
import '../../localization/l10n/app_localizations.dart';
import '../../router.dart';
import '../main_shell_tab_indices.dart';
import '../main_shell_tab_provider.dart';
import '../tab_scroll_registry.dart';
import '../widgets/shell_tab_app_bar_title.dart';

class InventoryTabScreen extends ConsumerStatefulWidget {
  const InventoryTabScreen({super.key});

  @override
  ConsumerState<InventoryTabScreen> createState() => _InventoryTabScreenState();
}

class _InventoryTabScreenState extends ConsumerState<InventoryTabScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  Timer? _searchDebounce;
  Timer? _categoryDebounce;

  void _onTextControllersChanged() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    TabScrollRegistry.register(MainShellTab.inventory, _scrollToTop);
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onTextControllersChanged);
    _categoryController.addListener(_onTextControllersChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(inventoryNotifierProvider.notifier).refresh());
    });
  }

  @override
  void dispose() {
    TabScrollRegistry.unregister(MainShellTab.inventory);
    _searchDebounce?.cancel();
    _categoryDebounce?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.removeListener(_onTextControllersChanged);
    _searchController.dispose();
    _categoryController.removeListener(_onTextControllersChanged);
    _categoryController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 240) {
      unawaited(ref.read(inventoryNotifierProvider.notifier).loadMore());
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
        ref.read(inventoryNotifierProvider.notifier).applySearch(value),
      );
    });
  }

  void _onCategoryChanged(String value) {
    _categoryDebounce?.cancel();
    _categoryDebounce = Timer(const Duration(milliseconds: 400), () {
      unawaited(
        ref.read(inventoryNotifierProvider.notifier).applyCategory(value),
      );
    });
  }

  String _sortLabel(AppLocalizations l10n, InventoryListSort sort) {
    switch (sort) {
      case InventoryListSort.relevance:
        return l10n.inventorySortRelevance;
      case InventoryListSort.nameAsc:
        return l10n.inventorySortNameAsc;
      case InventoryListSort.nameDesc:
        return l10n.inventorySortNameDesc;
      case InventoryListSort.categoryAsc:
        return l10n.inventorySortCategoryAsc;
      case InventoryListSort.categoryDesc:
        return l10n.inventorySortCategoryDesc;
    }
  }

  Future<void> _openDonateWithInventory(InventoryItem item) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: AppRoutes.donationCreate),
        builder: (BuildContext context) =>
            CreateDonationScreen(prefillInKindInventory: item),
      ),
    );
  }

  Future<void> _showSortBottomSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final notifier = ref.read(inventoryNotifierProvider.notifier);
    final currentSort = ref.read(inventoryNotifierProvider).sort;

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
                child: Text(
                  l10n.inventorySortLabel,
                  style: Theme.of(
                    sheetContext,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              ...InventoryListSort.values.map((InventoryListSort s) {
                final selected = s == currentSort;
                return ListTile(
                  title: Text(_sortLabel(l10n, s)),
                  selected: selected,
                  selectedTileColor: scheme.secondaryContainer.withValues(
                    alpha: 0.35,
                  ),
                  trailing: selected
                      ? Icon(Icons.check_rounded, color: scheme.primary)
                      : null,
                  onTap: () async {
                    Navigator.of(sheetContext).pop();
                    if (s != currentSort) {
                      await notifier.applySort(s);
                    }
                  },
                );
              }),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(mainShellTabIndexProvider, (int? prev, int next) {
      if (next == MainShellTab.inventory && prev != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToTop());
      }
    });
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(inventoryNotifierProvider);
    final notifier = ref.read(inventoryNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: scheme.surfaceContainer,
      appBar: AppBar(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        title: ShellTabAppBarTitle(
          icon: Icons.inventory_2_rounded,
          title: l10n.tabInventoryTitle,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: IconButton(
              tooltip: l10n.inventorySortLabel,
              style: IconButton.styleFrom(
                backgroundColor: scheme.secondaryContainer.withValues(alpha: 0.85),
                foregroundColor: scheme.onSecondaryContainer,
              ),
              onPressed: () => unawaited(_showSortBottomSheet()),
              icon: const Icon(Icons.sort_rounded),
            ),
          ),
        ],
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
                hintText: l10n.inventorySearchHint,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              controller: _categoryController,
              onChanged: _onCategoryChanged,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                hintText: l10n.inventoryCategoryHint,
                prefixIcon: Icon(
                  Icons.filter_list_rounded,
                  color: scheme.primary,
                ),
                suffixIcon: _categoryController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).cancelButtonLabel,
                        onPressed: () {
                          _categoryController.clear();
                          unawaited(notifier.applyCategory(''));
                        },
                        icon: Icon(
                          Icons.clear_rounded,
                          color: scheme.outline,
                        ),
                      ),
              ),
            ),
          ),
          Expanded(
            child: _buildBody(context, state: state, notifier: notifier),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required InventoryState state,
    required InventoryNotifier notifier,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    if (state.isLoading && state.items.isEmpty) {
      return const AppLoadingBody(message: null);
    }

    if (state.phase == InventoryPhase.error && state.items.isEmpty) {
      return AppErrorState(
        message: state.errorMessage?.trim().isNotEmpty == true
            ? state.errorMessage!.trim()
            : l10n.inventoryLoadError,
        retryLabel: l10n.homeRetry,
        onRetry: () => notifier.refresh(),
      );
    }

    if (state.items.isEmpty) {
      return AppEmptyState(
        title: l10n.inventoryEmptyTitle,
        message: l10n.inventoryEmpty,
        icon: Icons.inventory_2_outlined,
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
                  final item = state.items[index];
                  final id = item.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InventoryListTile(
                      item: item,
                      missingTitleFallback: l10n.inventoryItemFallback,
                      onTap: id != null
                          ? () => unawaited(_openDonateWithInventory(item))
                          : null,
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
