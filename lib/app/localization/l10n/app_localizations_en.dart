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
}
