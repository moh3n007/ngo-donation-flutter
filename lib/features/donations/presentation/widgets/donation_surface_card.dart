import 'package:flutter/material.dart';

import '../../../../core/widgets/app_outlined_surface_card.dart';

/// Donation-specific alias for [AppOutlinedSurfaceCard] (transparent + outline).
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

  @override
  Widget build(BuildContext context) {
    return AppOutlinedSurfaceCard(
      padding: padding,
      margin: margin,
      onTap: onTap,
      child: child,
    );
  }
}
