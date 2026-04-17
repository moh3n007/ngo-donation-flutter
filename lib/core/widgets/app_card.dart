import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';

/// Opinionated [Card] using theme [CardTheme] and consistent padding.
class AppCard extends StatelessWidget {
  const AppCard({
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
    final inner = Padding(
      padding: padding ?? AppSpacing.cardPadding,
      child: child,
    );
    return Card(
      margin: margin ?? EdgeInsets.zero,
      child: onTap == null
          ? inner
          : InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: inner,
            ),
    );
  }
}
