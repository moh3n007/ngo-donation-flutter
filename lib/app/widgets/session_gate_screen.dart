import 'package:flutter/material.dart';

import '../localization/l10n/app_localizations.dart';

/// Full-screen loading or recoverable error while session / donor profile is resolved.
class SessionGateScreen extends StatelessWidget {
  const SessionGateScreen({
    super.key,
    required this.showLoading,
    this.errorMessage,
    this.onRetry,
  });

  final bool showLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: showLoading
                ? const CircularProgressIndicator()
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.cloud_off_outlined, size: 48, color: scheme.error),
                      const SizedBox(height: 16),
                      Text(
                        errorMessage ?? '',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      if (onRetry != null) ...[
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: onRetry,
                          child: Text(l10n.sessionGateRetry),
                        ),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
