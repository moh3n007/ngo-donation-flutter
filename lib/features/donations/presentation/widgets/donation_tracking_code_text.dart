import 'package:flutter/material.dart';

/// Where [DonationTrackingCodeText] is used; drives size and emphasis only.
enum DonationTrackingCodeVariant {
  /// Home / donations list cards (tag line under the title).
  compact,

  /// Donation detail “Tracking code” value row.
  detail,
}

/// Single place for tracking-code typography: italic, airy letter-spacing,
/// tabular figures — used on list cards and detail.
class DonationTrackingCodeText extends StatelessWidget {
  /// Line height for [DonationTrackingCodeVariant.compact] (prefix labels on the same row should match).
  static const double compactLineHeight = 1.38;

  const DonationTrackingCodeText({
    super.key,
    required this.code,
    this.variant = DonationTrackingCodeVariant.compact,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String code;
  final DonationTrackingCodeVariant variant;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  static const List<FontFeature> _tabularFigures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  /// Shared tuning for all tracking-code displays.
  static TextStyle trackingStyle(
    BuildContext context, {
    required DonationTrackingCodeVariant variant,
  }) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final TextStyle base = switch (variant) {
      DonationTrackingCodeVariant.compact =>
        textTheme.labelSmall ?? const TextStyle(),
      DonationTrackingCodeVariant.detail =>
        textTheme.titleMedium ?? const TextStyle(),
    };

    return base.copyWith(
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w600,
      letterSpacing: switch (variant) {
        DonationTrackingCodeVariant.compact => 0.9,
        DonationTrackingCodeVariant.detail => 1.15,
      },
      height: switch (variant) {
        DonationTrackingCodeVariant.compact => compactLineHeight,
        DonationTrackingCodeVariant.detail => 1.38,
      },
      fontFeatures: _tabularFigures,
      color: scheme.primary.withValues(alpha: 0.92),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      code,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: trackingStyle(context, variant: variant),
    );
  }
}
