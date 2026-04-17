import 'package:flutter/material.dart';

import '../../../../core/widgets/app_outlined_surface_card.dart';
import '../../domain/entities/inventory_item.dart';
import '../mappers/inventory_category_icon_mapper.dart';

/// Inventory row: outlined transparent card (donations / shared list style).
class InventoryListTile extends StatelessWidget {
  const InventoryListTile({
    super.key,
    required this.item,
    required this.missingTitleFallback,
    this.onTap,
  });

  final InventoryItem item;
  final String missingTitleFallback;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final title = (item.itemName?.trim().isNotEmpty ?? false)
        ? item.itemName!.trim()
        : missingTitleFallback;
    final category = item.category?.trim();

    return AppOutlinedSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Icon(
                  inventoryCategoryIcon(category),
                  size: 24,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                if (category != null && category.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _InventoryCategoryChip(label: category),
                ],
              ],
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right_rounded,
              color: scheme.outlineVariant,
              size: 22,
            ),
          ],
        ],
      ),
    );
  }
}

class _InventoryCategoryChip extends StatelessWidget {
  const _InventoryCategoryChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final fg = scheme.onSecondaryContainer;
    final bg = scheme.secondaryContainer.withValues(alpha: 0.42);
    final border = scheme.outline.withValues(
      alpha: Theme.of(context).brightness == Brightness.dark ? 0.45 : 0.38,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: textTheme.labelSmall?.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}
