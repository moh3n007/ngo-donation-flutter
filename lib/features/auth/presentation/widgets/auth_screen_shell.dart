import 'package:flutter/material.dart';

/// Full-viewport auth layout: soft gradient, centered card area, footer hint.
class AuthScreenShell extends StatelessWidget {
  const AuthScreenShell({
    super.key,
    required this.header,
    required this.cardChild,
    required this.belowCard,
  });

  final Widget header;
  final Widget cardChild;
  final Widget belowCard;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primaryContainer.withValues(alpha: 0.55),
            scheme.surface,
            scheme.surfaceContainerHighest.withValues(alpha: 0.35),
          ],
          stops: const [0.0, 0.45, 1.0],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              header,
                              const SizedBox(height: 28),
                              Material(
                                elevation: 2,
                                shadowColor: scheme.shadow.withValues(
                                  alpha: 0.18,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                color: scheme.surface,
                                surfaceTintColor: scheme.surfaceTint,
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: cardChild,
                                ),
                              ),
                              const SizedBox(height: 20),
                              belowCard,
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
