import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import 'app_buttons.dart';

/// Recoverable error body with optional retry (localized labels from caller).
class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.message,
    required this.retryLabel,
    this.onRetry,
    this.title,
  });

  final String message;
  final String retryLabel;
  final VoidCallback? onRetry;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: AppSpacing.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 48, color: scheme.error),
            if (title != null && title!.trim().isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s2),
              Text(
                title!.trim(),
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.s2),
            Text(
              message.trim(),
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(color: scheme.onSurface),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacing.s3),
              AppPrimaryButton(label: retryLabel, onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}
