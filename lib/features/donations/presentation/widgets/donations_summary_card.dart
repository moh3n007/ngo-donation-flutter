import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../domain/entities/donations_summary.dart';

/// Summary of all user donations (cash + in-kind totals from API).
class DonationsSummaryCard extends StatelessWidget {
  const DonationsSummaryCard({
    super.key,
    required this.summary,
    required this.localeName,
    this.loading = false,
  });

  final DonationsSummary? summary;
  final String localeName;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (loading) {
      return Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.35)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.donationSummaryHeading,
                style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      );
    }

    final s = summary;
    if (s == null) {
      return const SizedBox.shrink();
    }

    final cashText = _formatCash(context, s.cashAmount, s.currencyLabel);
    final inKindLines = s.inKindLines;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.volunteer_activism_rounded,
                    size: 20,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.donationSummaryHeading,
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _MiniStat(
                    label: l10n.homeStatCash,
                    value: cashText.isEmpty ? l10n.homeStatCashEmpty : cashText,
                    icon: Icons.payments_outlined,
                    scheme: scheme,
                    textTheme: textTheme,
                    iconBackground: scheme.tertiaryContainer,
                    iconForeground: scheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MiniStat(
                    label: l10n.homeStatInKind,
                    value: inKindLines.isEmpty
                        ? l10n.homeStatInKindEmpty
                        : l10n.homeStatInKindQuantity(inKindLines.length),
                    icon: Icons.inventory_2_outlined,
                    scheme: scheme,
                    textTheme: textTheme,
                    iconBackground: scheme.secondaryContainer,
                    iconForeground: scheme.onSecondaryContainer,
                  ),
                ),
              ],
            ),
            if (inKindLines.isNotEmpty) ...[
              const SizedBox(height: 12),
              Divider(color: scheme.outlineVariant.withValues(alpha: 0.35)),
              const SizedBox(height: 8),
              ...inKindLines.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          e.itemName,
                          style: textTheme.bodyMedium,
                        ),
                      ),
                      Text(
                        '× ${e.quantity}',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatCash(BuildContext context, double? amount, String? currency) {
    if (amount == null) {
      return '';
    }
    final sym = currency ?? 'TRY';
    final locale = Localizations.localeOf(context).toString();
    try {
      return NumberFormat.currency(
        locale: locale,
        symbol: '$sym ',
        decimalDigits: 2,
      ).format(amount);
    } on Object {
      return '${amount.toStringAsFixed(2)} $sym';
    }
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.scheme,
    required this.textTheme,
    required this.iconBackground,
    required this.iconForeground,
  });

  final String label;
  final String value;
  final IconData icon;
  final ColorScheme scheme;
  final TextTheme textTheme;
  final Color iconBackground;
  final Color iconForeground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: iconForeground),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
