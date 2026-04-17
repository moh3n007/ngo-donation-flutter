import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/aid_request_list_item.dart';
import '../mappers/aid_request_category_icon_mapper.dart';

/// Single aid request row: category icon, titles, category chip, date.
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

    final radius = BorderRadius.circular(12);
    const double leadingSize = 72;

    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: leadingSize,
            height: leadingSize,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.75),
                borderRadius: radius,
              ),
              child: Center(
                child: Icon(
                  aidRequestCategoryIcon(item.category),
                  size: 34,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
          ),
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
                if (subtitle != null && subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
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
