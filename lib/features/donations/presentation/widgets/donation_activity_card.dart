import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import 'donation_surface_card.dart';
import '../models/donation_card_view_model.dart';
import 'donation_shared_visuals.dart';
import 'donation_tracking_code_text.dart';

/// Bordered card row for a donation (list + home activity).
class DonationActivityCard extends StatelessWidget {
  const DonationActivityCard({
    super.key,
    required this.model,
    required this.localeName,
    this.onTap,
    this.showTrailingChevron = false,
  });

  final DonationCardViewModel model;
  final String localeName;
  final VoidCallback? onTap;
  final bool showTrailingChevron;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final dateFmt = DateFormat.yMMMd(localeName);
    final title = donationActivityTitle(l10n, model);
    final statusLabel = donationStatusLabelFromValue(l10n, model.statusValue);
    final detail = _cashDetailLine(context);
    final tracking = model.trackingCode?.trim();

    return DonationSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DonationTypeLeadingIcon(typeValue: model.typeValue, size: 48, iconSize: 24),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: donationTypeTitleColor(scheme, model.typeValue),
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        DonationStatusPill(
                          label: statusLabel,
                          statusValue: model.statusValue,
                        ),
                        if (detail.isNotEmpty)
                          Text(
                            detail,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                              height: 1.35,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (model.submittedAt != null) ...[
                const SizedBox(width: 8),
                Text(
                  dateFmt.format(model.submittedAt!.toLocal()),
                  style: textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (showTrailingChevron && onTap != null) ...[
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.outlineVariant,
                  size: 22,
                ),
              ],
            ],
          ),
          if (tracking != null && tracking.isNotEmpty) ...[
            const SizedBox(height: 10),
            Semantics(
              label: '${l10n.donationListTrackingPrefix} $tracking',
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.tag_rounded,
                    size: 16,
                    color: scheme.primary.withValues(alpha: 0.85),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          l10n.donationListTrackingPrefix,
                          style: textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                            height: DonationTrackingCodeText.compactLineHeight,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: DonationTrackingCodeText(
                            code: tracking,
                            variant: DonationTrackingCodeVariant.compact,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Cash amount; empty for in-kind.
  String _cashDetailLine(BuildContext context) {
    if (model.typeValue != 1) {
      return '';
    }
    final amt = model.amount;
    if (amt == null) {
      return '';
    }
    final sym = model.currencyLabel ?? 'TRY';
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
