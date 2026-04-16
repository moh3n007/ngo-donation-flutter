import 'package:flutter/material.dart';

/// Visual category for [showAppSnackBar].
enum AppSnackKind { error, info, warning, success }

/// Floating, rounded snack bars with icon + color per [AppSnackKind].
void showAppSnackBar(
  BuildContext context,
  String message, {
  AppSnackKind kind = AppSnackKind.info,
  Duration duration = const Duration(seconds: 4),
}) {
  final trimmed = message.trim();
  if (trimmed.isEmpty) {
    return;
  }

  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();

  final style = _SnackStyle.from(context, kind);

  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      backgroundColor: style.background,
      duration: duration,
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(style.icon, color: style.foreground, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              trimmed,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: style.foreground,
                height: 1.35,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

final class _SnackStyle {
  const _SnackStyle({
    required this.background,
    required this.foreground,
    required this.icon,
  });

  final Color background;
  final Color foreground;
  final IconData icon;

  factory _SnackStyle.from(BuildContext context, AppSnackKind kind) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    switch (kind) {
      case AppSnackKind.error:
        return _SnackStyle(
          background: scheme.error,
          foreground: scheme.onError,
          icon: Icons.error_outline_rounded,
        );
      case AppSnackKind.info:
        return _SnackStyle(
          background: scheme.primary,
          foreground: scheme.onPrimary,
          icon: Icons.info_outline_rounded,
        );
      case AppSnackKind.warning:
        return _SnackStyle(
          background: isDark
              ? const Color(0xFFE65100)
              : const Color(0xFFFF8F00),
          foreground: isDark ? Colors.white : const Color(0xFF3E2723),
          icon: Icons.warning_amber_rounded,
        );
      case AppSnackKind.success:
        return _SnackStyle(
          background: isDark
              ? const Color(0xFF2E7D32)
              : const Color(0xFF388E3C),
          foreground: Colors.white,
          icon: Icons.check_circle_outline_rounded,
        );
    }
  }
}
