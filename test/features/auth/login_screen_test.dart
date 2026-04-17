import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/app/localization/l10n/app_localizations.dart';
import 'package:ngo_donation_app/app/session/app_session_notifier.dart';
import 'package:ngo_donation_app/app/session/app_session_phase.dart';
import 'package:ngo_donation_app/app/session/app_session_state.dart';
import 'package:ngo_donation_app/features/auth/domain/entities/auth_user.dart';
import 'package:ngo_donation_app/features/auth/presentation/providers/auth_notifier.dart';
import 'package:ngo_donation_app/features/auth/presentation/screens/login_screen.dart';
import 'package:ngo_donation_app/features/auth/presentation/state/auth_state.dart';

/// Avoids donor-profile API during login success path.
final class _TestAppSessionNotifier extends AppSessionNotifier {
  @override
  AppSessionState build() {
    return const AppSessionState(phase: AppSessionPhase.unauthenticated);
  }

  @override
  Future<void> completeAfterSignIn() async {}
}

final class _ImmediateLoginAuthNotifier extends AuthNotifier {
  @override
  AuthState build() {
    return const AuthState(phase: AuthPhase.unauthenticated);
  }

  @override
  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    state = AuthState(
      phase: AuthPhase.authenticated,
      user: AuthUser(id: 1, fullName: 'Test User', email: email),
      isLoading: false,
    );
  }
}

Widget _loginHarness(Widget child) {
  return ProviderScope(
    overrides: [
      authNotifierProvider.overrideWith(_ImmediateLoginAuthNotifier.new),
      appSessionNotifierProvider.overrideWith(_TestAppSessionNotifier.new),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  testWidgets('LoginScreen shows validation errors when fields empty', (
    tester,
  ) async {
    await tester.pumpWidget(_loginHarness(const LoginScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.text('Enter your email.'), findsOneWidget);
  });

  testWidgets('LoginScreen submits valid form and reaches authenticated state', (
    tester,
  ) async {
    await tester.pumpWidget(_loginHarness(const LoginScreen()));
    await tester.pumpAndSettle();

    final emailFields = find.byType(TextFormField);
    expect(emailFields, findsNWidgets(2));

    await tester.enterText(emailFields.first, 'a@b.com');
    await tester.enterText(emailFields.last, 'password1');
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(LoginScreen)),
    );
    final auth = container.read(authNotifierProvider);
    expect(auth.phase, AuthPhase.authenticated);
    expect(auth.user?.email, 'a@b.com');
  });
}
