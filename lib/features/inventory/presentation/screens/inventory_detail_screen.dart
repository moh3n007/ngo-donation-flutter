import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/usecases/get_inventory_details.dart';
import '../mappers/inventory_category_icon_mapper.dart';
import '../providers/inventory_providers.dart';

/// Full-screen inventory item (read-only).
class InventoryDetailScreen extends ConsumerStatefulWidget {
  const InventoryDetailScreen({super.key, required this.itemId});

  final int itemId;

  @override
  ConsumerState<InventoryDetailScreen> createState() =>
      _InventoryDetailScreenState();
}

class _InventoryDetailScreenState extends ConsumerState<InventoryDetailScreen> {
  bool _loading = true;
  String? _errorMessage;
  String? _title;
  String? _category;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _load();
    });
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    final useCase = ref.read(getInventoryDetailsUseCaseProvider);
    final result = await useCase(GetInventoryDetailsParams(id: widget.itemId));
    if (!mounted) {
      return;
    }
    if (result.isFailure) {
      setState(() {
        _loading = false;
        _errorMessage = result.failureOrNull?.message;
      });
      return;
    }
    final item = result.valueOrNull!;
    setState(() {
      _loading = false;
      _title = item.itemName?.trim();
      _category = item.category?.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final displayTitle = (_title != null && _title!.isNotEmpty)
        ? _title!
        : l10n.inventoryItemFallback;

    return Scaffold(
      appBar: AppBar(title: Text(displayTitle)),
      body: _loading
          ? const AppLoadingBody(message: null)
          : _errorMessage != null
          ? AppErrorState(
              message: _errorMessage!.trim().isNotEmpty
                  ? _errorMessage!.trim()
                  : l10n.inventoryLoadError,
              retryLabel: l10n.homeRetry,
              onRetry: _load,
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: AspectRatio(
                      aspectRatio: 16 / 10,
                      child: Center(
                        child: Icon(
                          inventoryCategoryIcon(_category),
                          size: 88,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    displayTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
                  if (_category != null && _category!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      l10n.inventoryDetailCategoryLabel,
                      style: textTheme.labelLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _category!,
                      style: textTheme.bodyLarge?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}
