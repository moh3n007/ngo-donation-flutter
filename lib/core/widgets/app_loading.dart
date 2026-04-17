import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';

/// Standard indeterminate progress using the primary color from the theme.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(strokeWidth: 3, color: scheme.primary),
    );
  }
}

/// Centers [AppLoadingIndicator] with optional message below.
class AppLoadingBody extends StatelessWidget {
  const AppLoadingBody({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: AppSpacing.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLoadingIndicator(size: 40),
            if (message != null && message!.trim().isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s2),
              Text(
                message!.trim(),
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(color: scheme.onSurface),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
