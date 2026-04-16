import 'package:flutter/material.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../router.dart';

/// Nested [Navigator] for login ↔ register. Not reachable when a session is active.
class AuthFlowShell extends StatelessWidget {
  const AuthFlowShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: AppRoutes.authLogin,
      onGenerateRoute: (settings) {
        return onGenerateAuthRoute(settings) ??
            PageRouteBuilder<void>(
              settings: settings,
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const LoginScreen(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
            );
      },
    );
  }
}
