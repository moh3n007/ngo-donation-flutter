import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';

/// Framed donation content: transparent fill so the scaffold shows through; edge is
/// defined by the border only.
class DonationSurfaceCard extends StatelessWidget {
  const DonationSurfaceCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

  static const double _radius = 20;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final borderColor = scheme.outline.withValues(
      alpha: scheme.brightness == Brightness.dark ? 0.55 : 0.42,
    );

    final inner = Padding(
      padding: padding ?? AppSpacing.cardPadding,
      child: child,
    );

    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Material(
        color: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
          side: BorderSide(color: borderColor, width: 1.25),
        ),
        clipBehavior: Clip.antiAlias,
        child: onTap == null
            ? inner
            : InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(_radius),
                child: inner,
              ),
      ),
    );
  }
}
