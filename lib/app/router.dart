import 'package:flutter/material.dart';

import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';

/// Central route names for the auth stack and in-app navigation.
///
/// Top-level navigation is driven by [AppSessionPhase] in [NgoDonationApp]; sub-stacks
/// use these names with nested [Navigator]s. See `docs/navigation-flow.md`.
abstract final class AppRoutes {
  const AppRoutes._();

  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';

  /// Pushed on the active tab’s [Navigator] from home (notifications inbox).
  static const String notificationsList = '/notifications/list';

  /// Inventory item detail (Inventory tab stack).
  static const String inventoryDetail = '/inventory/detail';

  /// Donations tab stack.
  static const String donationDetail = '/donations/detail';
  static const String donationCreate = '/donations/create';
}

/// Builds routes for the **auth-only** nested [Navigator] (login ↔ register).
Route<dynamic>? onGenerateAuthRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.authLogin:
      return PageRouteBuilder<void>(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );
    case AppRoutes.authRegister:
      return PageRouteBuilder<void>(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) =>
            const RegisterScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );
    default:
      return null;
  }
}
