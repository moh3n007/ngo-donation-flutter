import 'package:flutter/material.dart';

import '../../../../app/localization/l10n/app_localizations.dart';

/// One in-kind donation line: header, full-width [inventorySlot], then [quantitySlot].
class InKindDonationLineCard extends StatelessWidget {
  const InKindDonationLineCard({
    super.key,
    required this.displayNumber,
    required this.title,
    required this.inventorySlot,
    required this.quantityLabel,
    required this.quantitySlot,
    this.showRemove = false,
    this.onRemove,
  });

  /// 1-based index shown in the badge.
  final int displayNumber;
  final String title;
  final Widget inventorySlot;
  final String quantityLabel;
  final Widget quantitySlot;
  final bool showRemove;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      elevation: 0,
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: scheme.secondaryContainer.withValues(
                    alpha: 0.85,
                  ),
                  foregroundColor: scheme.onSecondaryContainer,
                  child: Text(
                    '$displayNumber',
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                if (showRemove && onRemove != null)
                  IconButton(
                    tooltip: AppLocalizations.of(context)!.donationCreateRemoveLine,
                    style: IconButton.styleFrom(
                      foregroundColor: scheme.error,
                    ),
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            inventorySlot,
            const SizedBox(height: 18),
            Text(
              quantityLabel,
              style: textTheme.labelLarge?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            quantitySlot,
          ],
        ),
      ),
    );
  }
}
