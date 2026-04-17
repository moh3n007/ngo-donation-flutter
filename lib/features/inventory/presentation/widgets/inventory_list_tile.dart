import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/inventory_item.dart';
import '../mappers/inventory_category_icon_mapper.dart';

/// Single inventory row: category-mapped leading icon, title, category chip.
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

    final radius = BorderRadius.circular(12);
    const double leadingSize = 72;

    final leading = SizedBox(
      width: leadingSize,
      height: leadingSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.primaryContainer.withValues(alpha: 0.75),
          borderRadius: radius,
        ),
        child: Center(
          child: Icon(
            inventoryCategoryIcon(category),
            size: 34,
            color: scheme.onPrimaryContainer,
          ),
        ),
      ),
    );

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          leading,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (category != null && category.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        child: Text(
                          category,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
