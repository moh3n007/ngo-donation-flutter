import '../../../../app/localization/l10n/app_localizations.dart';
import 'auth_input_rules.dart';

/// Form [FormFieldValidator]s backed by [AppLocalizations].
final class AuthInputValidators {
  AuthInputValidators(this._l10n);

  final AppLocalizations _l10n;

  String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) {
      return _l10n.authValidationEmailRequired;
    }
    if (!AuthInputRules.isPlausibleEmail(v)) {
      return _l10n.authValidationEmailInvalid;
    }
    return null;
  }

  String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) {
      return _l10n.authValidationPasswordRequired;
    }
    if (v.length < AuthInputRules.minPasswordLength) {
      return _l10n.authValidationPasswordMinLength(
        AuthInputRules.minPasswordLength,
      );
    }
    return null;
  }

  String? fullName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) {
      return _l10n.authValidationFullNameRequired;
    }
    return null;
  }
}
