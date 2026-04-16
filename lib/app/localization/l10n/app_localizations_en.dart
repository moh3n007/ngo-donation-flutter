// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NGO Donation';

  @override
  String get healthCheckSectionTitle => 'Backend connectivity';

  @override
  String get healthCheckBaseUrlCaption =>
      'Active API base URL (from dart-define or default):';

  @override
  String get healthCheckButton => 'Call GET /api/Health';

  @override
  String get healthCheckRunning => 'Calling…';

  @override
  String healthCheckSuccess(String status) {
    return 'Server status: $status';
  }

  @override
  String healthCheckError(String message) {
    return 'Request failed: $message';
  }

  @override
  String get authLoginHeadline => 'Welcome back';

  @override
  String get authLoginSubtitle =>
      'Sign in to continue supporting causes you care about.';

  @override
  String get authRegisterHeadline => 'Join as a donor';

  @override
  String get authRegisterSubtitle =>
      'Create your account to make and track donations securely.';

  @override
  String get authNoAccountPrompt => 'Don\'t have an account?';

  @override
  String get authHasAccountPrompt => 'Already have an account?';

  @override
  String get authLoginButton => 'Log in';

  @override
  String get authRegisterButton => 'Create account';

  @override
  String get authFieldEmail => 'Email';

  @override
  String get authFieldPassword => 'Password';

  @override
  String get authFieldFullName => 'Full name';

  @override
  String get authDonorOnlyHint =>
      'Donor accounts only. Staff and admin use separate apps.';

  @override
  String get authLogoutTooltip => 'Log out';

  @override
  String get authValidationEmailRequired => 'Enter your email.';

  @override
  String get authValidationEmailInvalid => 'Enter a valid email address.';

  @override
  String get authValidationPasswordRequired => 'Enter your password.';

  @override
  String authValidationPasswordMinLength(int min) {
    return 'Password must be at least $min characters.';
  }

  @override
  String get authValidationFullNameRequired => 'Enter your full name.';
}
