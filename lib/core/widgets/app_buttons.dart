import 'package:flutter/material.dart';

/// Primary action — uses [FilledButton] from the current theme.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final child = Text(label);
    if (icon != null) {
      return FilledButton.icon(onPressed: onPressed, icon: icon!, label: child);
    }
    return FilledButton(onPressed: onPressed, child: child);
  }
}

/// Secondary action — uses [OutlinedButton] from the current theme.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final child = Text(label);
    if (icon != null) {
      return OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon!,
        label: child,
      );
    }
    return OutlinedButton(onPressed: onPressed, child: child);
  }
}

/// Low-emphasis action — uses [TextButton] from the current theme.
class AppTertiaryButton extends StatelessWidget {
  const AppTertiaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final child = Text(label);
    if (icon != null) {
      return TextButton.icon(onPressed: onPressed, icon: icon!, label: child);
    }
    return TextButton(onPressed: onPressed, child: child);
  }
}
