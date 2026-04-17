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

  @override
  String get sessionGateRetry => 'Retry';

  @override
  String get navHome => 'Home';

  @override
  String get navAidRequests => 'Aid';

  @override
  String get navInventory => 'Stock';

  @override
  String get navDonations => 'Donations';

  @override
  String get navProfile => 'Profile';

  @override
  String get tabHomeTitle => 'Home';

  @override
  String get tabHomeIntro =>
      'Welcome. Use the tabs below to explore aid requests, inventory, and your donations.';

  @override
  String get tabAidRequestsTitle => 'Aid requests';

  @override
  String get tabInventoryTitle => 'Inventory';

  @override
  String get tabDonationsTitle => 'Donations';

  @override
  String get tabProfileTitle => 'Profile';

  @override
  String get tabPlaceholderBody =>
      'This section will be filled in as features are implemented.';

  @override
  String get profileAccountEmailLabel => 'Signed in as';

  @override
  String get profileSectionAccount => 'Account';

  @override
  String get profileSectionPreferences => 'Preferences';

  @override
  String get profileTileTheme => 'Theme';

  @override
  String get profileTileLanguage => 'Language';

  @override
  String get profileThemeSystem => 'System default';

  @override
  String get profileThemeLight => 'Light';

  @override
  String get profileThemeDark => 'Dark';

  @override
  String get profileLanguageSystem => 'System default';

  @override
  String get profileLanguageEnglish => 'English';

  @override
  String get profileLanguageTurkish => 'Turkish';

  @override
  String get profileBottomSheetChooseTheme => 'Theme';

  @override
  String get profileBottomSheetChooseLanguage => 'Language';

  @override
  String get profileNameFallback => 'Donor';

  @override
  String get profileSignOutSubtitle =>
      'Sign out of your donor account on this device.';

  @override
  String get donorProfileTitle => 'Your donor profile';

  @override
  String get donorProfileSubtitle =>
      'We need a few details before you can use the app.';

  @override
  String get donorProfileDonorTypeLabel => 'Donor type';

  @override
  String get donorProfileDonorTypeOption1 => 'Individual';

  @override
  String get donorProfileDonorTypeOption2 => 'Corporate';

  @override
  String get donorProfileDonorTypeUnknown => 'Unknown';

  @override
  String get donorProfilePhoneLabel => 'Phone';

  @override
  String get donorProfilePhoneMaskHint => '0(xxx)xxx-xx-xx';

  @override
  String get donorProfileAddressLabel => 'Address (optional)';

  @override
  String get donorProfileCityLabel => 'City (optional)';

  @override
  String get donorProfileCountryLabel => 'Country (optional)';

  @override
  String get donorProfileOrganizationLabel => 'Organization (optional)';

  @override
  String get donorProfileSubmitButton => 'Save and continue';

  @override
  String get donorProfileValidationPhoneRequired => 'Enter your phone number.';

  @override
  String get donorProfileValidationPhoneMask =>
      'Enter the full number in format 0(xxx)xxx-xx-xx (11 digits).';

  @override
  String donorProfileValidationFieldMaxLength(int max) {
    return 'Must be at most $max characters.';
  }

  @override
  String get donorProfileEditTitle => 'Edit donor profile';

  @override
  String get donorProfileEditSubtitle =>
      'Update your contact details. Donor type cannot be changed here.';

  @override
  String get donorProfileEditSaveButton => 'Save changes';

  @override
  String get donorProfileEditSuccess => 'Profile saved.';

  @override
  String get donorProfileLoadError => 'Could not load your donor profile.';

  @override
  String get donorProfileReadOnlyDonorTypeLabel => 'Donor type';

  @override
  String get profileTileEditDonorProfile => 'Donor details';

  @override
  String get profileTileEditDonorProfileSubtitle =>
      'Phone and address; organization for corporate donors';
}
