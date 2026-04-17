import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_snackbar.dart';
import 'donation_surface_card.dart';
import '../../domain/entities/donation_detail.dart';
import '../../domain/entities/donation_enums.dart';
import 'donation_shared_visuals.dart';
import 'donation_tracking_code_text.dart';

/// Shared body content for [DonationDetailScreen] and any surface that needs the same layout.
class DonationDetailSections extends StatelessWidget {
  const DonationDetailSections({
    super.key,
    required this.detail,
    required this.inventoryNameById,
  });

  final DonationDetail detail;
  final Map<int, String> inventoryNameById;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);

    final typeDisc = switch (detail.type) {
      DonationTypeKind.cash => 1,
      DonationTypeKind.inKind => 2,
      DonationTypeKind.unknown => null,
    };
    final statusDisc = switch (detail.status) {
      DonationStatusKind.pending => 1,
      DonationStatusKind.verified => 2,
      DonationStatusKind.rejected => 3,
      DonationStatusKind.unknown => null,
    };

    final typeTitle = donationTypeLabelFromValue(l10n, typeDisc);
    final statusLabel = donationStatusLabelFromValue(l10n, statusDisc);
    final amountLine = _formatAmount(context, detail);
    final tracking = detail.trackingCode?.trim();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        DonationSurfaceCard(
          padding: const EdgeInsets.all(AppSpacing.s2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DonationTypeLeadingIcon(
                typeValue: typeDisc,
                size: 56,
                iconSize: 28,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      typeTitle,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: donationTypeTitleColor(scheme, typeDisc),
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DonationStatusPill(
                      label: statusLabel,
                      statusValue: statusDisc,
                    ),
                    if (detail.submittedAt != null) ...[
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            dateFmt.format(detail.submittedAt!.toLocal()),
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        if (amountLine != null) ...[
          const SizedBox(height: 12),
          DonationSurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.s2),
            child: _DetailRow(
              icon: Icons.account_balance_wallet_outlined,
              iconColor: scheme.tertiary,
              label: l10n.donationDetailAmountLabel,
              value: amountLine,
              scheme: scheme,
              textTheme: textTheme,
            ),
          ),
        ],
        if (tracking != null && tracking.isNotEmpty) ...[
          const SizedBox(height: 12),
          DonationSurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.s2),
            child: _DetailRow(
              icon: Icons.tag_rounded,
              iconColor: scheme.primary,
              label: l10n.donationDetailTrackingLabel,
              value: tracking,
              valueChild: DonationTrackingCodeText(
                code: tracking,
                variant: DonationTrackingCodeVariant.detail,
              ),
              scheme: scheme,
              textTheme: textTheme,
              emphasizeValue: true,
              copyText: tracking,
              copyTooltip: l10n.donationDetailTrackingCopyTooltip,
              copiedMessage: l10n.donationDetailTrackingCopied,
            ),
          ),
        ],
        if (detail.lines.isNotEmpty) ...[
          const SizedBox(height: 12),
          DonationSurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.s2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 20,
                      color: scheme.secondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.donationDetailItemsHeading,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ...detail.lines.map((line) {
                  final id = line.inventoryId;
                  final q = line.quantity ?? 0;
                  final name = id != null ? inventoryNameById[id] : null;
                  final lineText = (name != null && name.isNotEmpty)
                      ? l10n.donationDetailInventoryNameLine(name, '$q')
                      : l10n.donationDetailInventoryLine('${id ?? '—'}', '$q');
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.subdirectory_arrow_right_rounded,
                            size: 20,
                            color: scheme.secondary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            lineText,
                            style: textTheme.bodyLarge?.copyWith(height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ],
    );
  }

  String? _formatAmount(BuildContext context, DonationDetail d) {
    if (d.type != DonationTypeKind.cash) {
      return null;
    }
    final amt = d.amount;
    if (amt == null) {
      return '—';
    }
    final sym = d.currencyLabel ?? 'TRY';
    final locale = Localizations.localeOf(context).toString();
    try {
      return NumberFormat.currency(
        locale: locale,
        symbol: '$sym ',
        decimalDigits: 2,
      ).format(amt);
    } on Object {
      return '${amt.toStringAsFixed(2)} $sym';
    }
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.scheme,
    required this.textTheme,
    this.emphasizeValue = false,
    this.valueChild,
    this.copyText,
    this.copyTooltip,
    this.copiedMessage,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final ColorScheme scheme;
  final TextTheme textTheme;
  final bool emphasizeValue;
  /// When set, shown instead of a plain [Text] for [value] (e.g. tracking code styling).
  final Widget? valueChild;
  final String? copyText;
  final String? copyTooltip;
  final String? copiedMessage;

  Future<void> _copy(BuildContext context) async {
    final text = copyText?.trim();
    if (text == null || text.isEmpty || copiedMessage == null) {
      return;
    }
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) {
      return;
    }
    showAppSnackBar(context, copiedMessage!, kind: AppSnackKind.success);
  }

  @override
  Widget build(BuildContext context) {
    final valueStyle = emphasizeValue
        ? textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)
        : textTheme.bodyLarge;
    final showCopy =
        copyText != null &&
        copyText!.trim().isNotEmpty &&
        copyTooltip != null &&
        copiedMessage != null;

    final Widget valueWidget =
        valueChild ?? Text(value, style: valueStyle);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: iconColor),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              if (showCopy)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: valueWidget),
                    IconButton(
                      tooltip: copyTooltip,
                      visualDensity: VisualDensity.compact,
                      style: IconButton.styleFrom(
                        foregroundColor: scheme.primary,
                      ),
                      onPressed: () => _copy(context),
                      icon: const Icon(Icons.copy_rounded, size: 22),
                    ),
                  ],
                )
              else
                valueWidget,
            ],
          ),
        ),
      ],
    );
  }
}
