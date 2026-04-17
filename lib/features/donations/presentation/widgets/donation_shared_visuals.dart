import 'package:flutter/material.dart';

import '../../../../app/localization/l10n/app_localizations.dart';

import '../models/donation_card_view_model.dart';

/// Title color for donation type (cash vs in-kind), aligned with Material [ColorScheme].
Color donationTypeTitleColor(ColorScheme scheme, int? typeValue) {
  return switch (typeValue) {
    1 => scheme.tertiary,
    2 => scheme.secondary,
    _ => scheme.onSurface,
  };
}

Color _donationStatusForeground(
  ColorScheme scheme,
  Brightness brightness,
  int? statusValue,
) {
  final dark = brightness == Brightness.dark;
  return switch (statusValue) {
    1 => dark ? const Color(0xFFFFCA28) : const Color(0xFFF9A825),
    2 => dark ? const Color(0xFF81C784) : const Color(0xFF2E7D32),
    3 => dark ? const Color(0xFFEF5350) : scheme.error,
    _ => scheme.onSurfaceVariant,
  };
}

Color _donationStatusBackground(
  ColorScheme scheme,
  Brightness brightness,
  int? statusValue,
) {
  final fg = _donationStatusForeground(scheme, brightness, statusValue);
  return fg.withValues(alpha: brightness == Brightness.dark ? 0.22 : 0.14);
}

/// Rounded icon box for cash vs in-kind (and unknown).
class DonationTypeLeadingIcon extends StatelessWidget {
  const DonationTypeLeadingIcon({
    super.key,
    required this.typeValue,
    this.size = 48,
    this.iconSize = 24,
  });

  final int? typeValue;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (typeValue == null) {
      return SizedBox(
        width: size,
        height: size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            Icons.help_outline_rounded,
            color: scheme.onSurfaceVariant,
            size: iconSize,
          ),
        ),
      );
    }
    final isInKind = typeValue == 2;
    final bg = isInKind ? scheme.secondaryContainer : scheme.tertiaryContainer;
    final fg = isInKind
        ? scheme.onSecondaryContainer
        : scheme.onTertiaryContainer;
    return SizedBox(
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bg.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          isInKind ? Icons.inventory_2_outlined : Icons.payments_outlined,
          color: fg,
          size: iconSize,
        ),
      ),
    );
  }
}

/// Compact status label with pill background (list + detail).
class DonationStatusPill extends StatelessWidget {
  const DonationStatusPill({
    super.key,
    required this.label,
    required this.statusValue,
  });

  final String label;
  final int? statusValue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final brightness = Theme.of(context).brightness;
    final fg = _donationStatusForeground(scheme, brightness, statusValue);
    final bg = _donationStatusBackground(scheme, brightness, statusValue);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: textTheme.labelSmall?.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.15,
        ),
      ),
    );
  }
}

String donationActivityTitle(AppLocalizations l10n, DonationCardViewModel r) {
  if (r.typeValue == 2) {
    final n = r.inKindLineCount;
    if (n != null && n > 0) {
      return l10n.homeActivityInKindWithCount(n);
    }
    return l10n.donationTypeInKind;
  }
  return donationTypeLabelFromValue(l10n, r.typeValue);
}

String donationTypeLabelFromValue(AppLocalizations l10n, int? v) {
  return switch (v) {
    1 => l10n.donationTypeCash,
    2 => l10n.donationTypeInKind,
    _ => l10n.donationTypeUnknown,
  };
}

String donationStatusLabelFromValue(AppLocalizations l10n, int? v) {
  return switch (v) {
    1 => l10n.donationStatusPending,
    2 => l10n.donationStatusVerified,
    3 => l10n.donationStatusRejected,
    _ => l10n.donationStatusUnknown,
  };
}
