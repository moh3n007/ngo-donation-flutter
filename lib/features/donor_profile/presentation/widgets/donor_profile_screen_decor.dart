import 'package:flutter/material.dart';

/// Full-screen wash (primary → surface → tertiary hint).
LinearGradient donorProfilePageBackdrop(ColorScheme scheme) {
  final base = scheme.surface;
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.10), base),
      base,
      Color.alphaBlend(scheme.tertiary.withValues(alpha: 0.09), base),
    ],
    stops: const [0.0, 0.42, 1.0],
  );
}

LinearGradient donorProfileHeroCardGradient(ColorScheme scheme) {
  final base = scheme.surface;
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.14), base),
      Color.alphaBlend(scheme.primaryContainer.withValues(alpha: 0.32), base),
    ],
  );
}

LinearGradient donorProfilePanelGradient(ColorScheme scheme) {
  final base = scheme.surface;
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.06), base),
      Color.alphaBlend(scheme.secondary.withValues(alpha: 0.05), base),
    ],
  );
}

LinearGradient donorProfileIconChipGradient(ColorScheme scheme) {
  final base = scheme.surface;
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.18), base),
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.06), base),
    ],
  );
}

/// Rounded section with a soft gradient and hairline border.
class DonorProfileOutlinePanel extends StatelessWidget {
  const DonorProfileOutlinePanel({
    super.key,
    required this.scheme,
    required this.child,
  });

  final ColorScheme scheme;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: donorProfilePanelGradient(scheme),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
      ),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }
}

/// Top intro card: icon + subtitle on the shared gradient system.
class DonorProfileInfoHero extends StatelessWidget {
  const DonorProfileInfoHero({
    super.key,
    required this.scheme,
    required this.textTheme,
    required this.subtitle,
    this.icon = Icons.volunteer_activism_outlined,
  });

  final ColorScheme scheme;
  final TextTheme textTheme;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: donorProfileHeroCardGradient(scheme),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: donorProfileIconChipGradient(scheme),
              border: Border.all(
                color: scheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            child: Icon(icon, size: 28, color: scheme.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              subtitle,
              style: textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
