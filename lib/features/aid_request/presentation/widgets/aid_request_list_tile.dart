import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/app_outlined_surface_card.dart';
import '../../domain/entities/aid_request_list_item.dart';
import '../mappers/aid_request_category_icon_mapper.dart';

/// Aid request row: outlined transparent card (inventory / donations list style).
class AidRequestListTile extends StatelessWidget {
  const AidRequestListTile({
    super.key,
    required this.item,
    required this.localeName,
    required this.missingTitleFallback,
  });

  final AidRequestListItem item;
  final String localeName;
  final String missingTitleFallback;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final title = (item.itemName?.trim().isNotEmpty ?? false)
        ? item.itemName!.trim()
        : missingTitleFallback;
    final subtitle = item.beneficiaryName?.trim();
    final category = item.category?.trim();

    String? dateLine;
    final created = item.createdAt;
    if (created != null) {
      final local = created.toLocal();
      dateLine = DateFormat.yMMMd(localeName).format(local);
    }

    return AppOutlinedSurfaceCard(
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
                  aidRequestCategoryIcon(item.category),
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
                if (subtitle != null && subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                ],
                if (category != null && category.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _AidCategoryChip(label: category),
                ],
                if (dateLine != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    dateLine,
                    style: textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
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

class _AidCategoryChip extends StatelessWidget {
  const _AidCategoryChip({required this.label});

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
