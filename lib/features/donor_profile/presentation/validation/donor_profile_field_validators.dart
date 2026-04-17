import '../../../../app/localization/l10n/app_localizations.dart';
import '../../domain/tr_phone_mask.dart';

/// Localized [FormFieldValidator]s for donor profile forms (create + edit).
abstract final class DonorProfileFieldValidators {
  DonorProfileFieldValidators._();

  static String? phoneRequired(AppLocalizations l10n, String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) {
      return l10n.donorProfileValidationPhoneRequired;
    }
    if (!TrPhoneMask.isComplete(v)) {
      return l10n.donorProfileValidationPhoneMask;
    }
    return null;
  }

  static String? optionalLength(
    AppLocalizations l10n,
    String? value,
    int maxLength,
  ) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) {
      return null;
    }
    if (v.length > maxLength) {
      return l10n.donorProfileValidationFieldMaxLength(maxLength);
    }
    return null;
  }
}
