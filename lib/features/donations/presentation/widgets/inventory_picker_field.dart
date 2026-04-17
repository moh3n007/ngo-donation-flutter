import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../inventory/domain/entities/inventory_item.dart';
import '../../../inventory/domain/entities/inventory_list_sort.dart';
import '../../../inventory/domain/usecases/get_inventory_items.dart';
import '../../../inventory/presentation/providers/inventory_providers.dart';

/// Searchable inventory selector: default first [kDefaultPageSize] items, then
/// search-driven results from [GetInventoryItems].
class InventoryPickerField extends ConsumerWidget {
  const InventoryPickerField({
    super.key,
    required this.value,
    required this.onChanged,
    this.errorText,
    required this.decoration,
  });

  final InventoryItem? value;
  final ValueChanged<InventoryItem?> onChanged;
  final String? errorText;
  final InputDecoration decoration;

  static const int kDefaultPageSize = 10;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;

    final display = value?.itemName?.trim().isNotEmpty == true
        ? value!.itemName!.trim()
        : (value?.id != null ? '#${value!.id}' : null);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () async {
        final picked = await showModalBottomSheet<InventoryItem>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (BuildContext sheetContext) {
            return _InventorySearchSheet(
              getItems: ({String? search, required int pageSize}) async {
                final useCase = ref.read(getInventoryItemsUseCaseProvider);
                final result = await useCase(
                  GetInventoryItemsParams(
                    search: search,
                    category: null,
                    sort: InventoryListSort.nameAsc,
                    page: 1,
                    pageSize: pageSize,
                  ),
                );
                if (result.isFailure) {
                  throw Exception(result.failureOrNull?.message ?? '');
                }
                return result.valueOrNull!.items;
              },
            );
          },
        );
        if (picked != null) {
          onChanged(picked);
        }
      },
      child: InputDecorator(
        decoration: decoration.copyWith(
          errorText: errorText,
          suffixIcon: Icon(Icons.arrow_drop_down_rounded, color: scheme.primary),
        ),
        isEmpty: display == null,
        child: Text(
          display ?? (decoration.hintText ?? ''),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: display == null
                ? scheme.onSurfaceVariant
                : scheme.onSurface,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

typedef _LoadItems = Future<List<InventoryItem>> Function({
  String? search,
  required int pageSize,
});

class _InventorySearchSheet extends StatefulWidget {
  const _InventorySearchSheet({required this.getItems});

  final _LoadItems getItems;

  @override
  State<_InventorySearchSheet> createState() => _InventorySearchSheetState();
}

class _InventorySearchSheetState extends State<_InventorySearchSheet> {
  final TextEditingController _search = TextEditingController();
  Timer? _debounce;

  List<InventoryItem> _items = [];
  bool _loading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _search.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_fetch(search: null));
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.removeListener(_onSearchChanged);
    _search.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final q = _search.text.trim();
      unawaited(_fetch(search: q.isEmpty ? null : q));
    });
  }

  Future<void> _fetch({String? search}) async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      final trimmed = search?.trim();
      final defaultList = trimmed == null || trimmed.isEmpty;
      final items = await widget.getItems(
        search: defaultList ? null : trimmed,
        pageSize: defaultList
            ? InventoryPickerField.kDefaultPageSize
            : 30,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _items = items;
        _loading = false;
      });
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _errorMessage = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.72;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: maxHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                l10n.donationCreateInventorySheetTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.inventorySearchHint,
                  prefixIcon: Icon(Icons.search_rounded, color: scheme.primary),
                  filled: true,
                  fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(child: _buildList(context, l10n, scheme)),
          ],
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme scheme,
  ) {
    if (_loading) {
      return const Center(child: AppLoadingIndicator());
    }
    if (_errorMessage != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: AppErrorState(
          message: l10n.donationCreateInventoryLoadError,
          retryLabel: l10n.homeRetry,
          onRetry: () => unawaited(
            _fetch(
              search: _search.text.trim().isEmpty ? null : _search.text.trim(),
            ),
          ),
        ),
      );
    }
    if (_items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            l10n.donationCreateInventoryEmpty,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 24),
      itemCount: _items.length,
      separatorBuilder: (_, _) => Divider(
        height: 1,
        color: scheme.outlineVariant.withValues(alpha: 0.35),
      ),
      itemBuilder: (BuildContext context, int index) {
        final item = _items[index];
        final title = item.itemName?.trim().isNotEmpty == true
            ? item.itemName!.trim()
            : l10n.inventoryItemFallback;
        final cat = item.category?.trim();
        return ListTile(
          title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: (cat != null && cat.isNotEmpty)
              ? Text(cat, maxLines: 1, overflow: TextOverflow.ellipsis)
              : null,
          trailing: item.id != null
              ? Text(
                  '#${item.id}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                )
              : null,
          onTap: () => Navigator.of(context).pop(item),
        );
      },
    );
  }
}
