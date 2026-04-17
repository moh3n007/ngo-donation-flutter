import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// Application title shown in the task switcher and where the OS displays an app name.
  ///
  /// In en, this message translates to:
  /// **'NGO Donation'**
  String get appTitle;

  /// No description provided for @healthCheckSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Backend connectivity'**
  String get healthCheckSectionTitle;

  /// No description provided for @healthCheckBaseUrlCaption.
  ///
  /// In en, this message translates to:
  /// **'Active API base URL (from dart-define or default):'**
  String get healthCheckBaseUrlCaption;

  /// No description provided for @healthCheckButton.
  ///
  /// In en, this message translates to:
  /// **'Call GET /api/Health'**
  String get healthCheckButton;

  /// No description provided for @healthCheckRunning.
  ///
  /// In en, this message translates to:
  /// **'Calling…'**
  String get healthCheckRunning;

  /// No description provided for @healthCheckSuccess.
  ///
  /// In en, this message translates to:
  /// **'Server status: {status}'**
  String healthCheckSuccess(String status);

  /// No description provided for @healthCheckError.
  ///
  /// In en, this message translates to:
  /// **'Request failed: {message}'**
  String healthCheckError(String message);

  /// No description provided for @authLoginHeadline.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authLoginHeadline;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue supporting causes you care about.'**
  String get authLoginSubtitle;

  /// No description provided for @authRegisterHeadline.
  ///
  /// In en, this message translates to:
  /// **'Join as a donor'**
  String get authRegisterHeadline;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account to make and track donations securely.'**
  String get authRegisterSubtitle;

  /// No description provided for @authNoAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authNoAccountPrompt;

  /// No description provided for @authHasAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHasAccountPrompt;

  /// No description provided for @authLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLoginButton;

  /// No description provided for @authRegisterButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authRegisterButton;

  /// No description provided for @authFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authFieldEmail;

  /// No description provided for @authFieldPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authFieldPassword;

  /// No description provided for @authFieldFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get authFieldFullName;

  /// No description provided for @authDonorOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Donor accounts only. Staff and admin use separate apps.'**
  String get authDonorOnlyHint;

  /// No description provided for @authLogoutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get authLogoutTooltip;

  /// No description provided for @authValidationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email.'**
  String get authValidationEmailRequired;

  /// No description provided for @authValidationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get authValidationEmailInvalid;

  /// No description provided for @authValidationPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get authValidationPasswordRequired;

  /// No description provided for @authValidationPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {min} characters.'**
  String authValidationPasswordMinLength(int min);

  /// No description provided for @authValidationFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get authValidationFullNameRequired;

  /// No description provided for @sessionGateRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get sessionGateRetry;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navAidRequests.
  ///
  /// In en, this message translates to:
  /// **'Aid'**
  String get navAidRequests;

  /// No description provided for @navInventory.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get navInventory;

  /// No description provided for @navDonations.
  ///
  /// In en, this message translates to:
  /// **'Donations'**
  String get navDonations;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @tabHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHomeTitle;

  /// No description provided for @tabHomeIntro.
  ///
  /// In en, this message translates to:
  /// **'Welcome. Use the tabs below to explore aid requests, inventory, and your donations.'**
  String get tabHomeIntro;

  /// No description provided for @tabAidRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Aid requests'**
  String get tabAidRequestsTitle;

  /// No description provided for @tabInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get tabInventoryTitle;

  /// No description provided for @tabDonationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Donations'**
  String get tabDonationsTitle;

  /// No description provided for @tabProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfileTitle;

  /// No description provided for @tabPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'This section will be filled in as features are implemented.'**
  String get tabPlaceholderBody;

  /// No description provided for @profileAccountEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Signed in as'**
  String get profileAccountEmailLabel;

  /// No description provided for @profileSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileSectionAccount;

  /// No description provided for @profileSectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profileSectionPreferences;

  /// No description provided for @profileTileTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get profileTileTheme;

  /// No description provided for @profileTileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileTileLanguage;

  /// No description provided for @profileThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get profileThemeSystem;

  /// No description provided for @profileThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profileThemeLight;

  /// No description provided for @profileThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profileThemeDark;

  /// No description provided for @profileLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get profileLanguageSystem;

  /// No description provided for @profileLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get profileLanguageEnglish;

  /// No description provided for @profileLanguageTurkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get profileLanguageTurkish;

  /// No description provided for @profileBottomSheetChooseTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get profileBottomSheetChooseTheme;

  /// No description provided for @profileBottomSheetChooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileBottomSheetChooseLanguage;

  /// No description provided for @profileNameFallback.
  ///
  /// In en, this message translates to:
  /// **'Donor'**
  String get profileNameFallback;

  /// No description provided for @profileSignOutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of your donor account on this device.'**
  String get profileSignOutSubtitle;

  /// No description provided for @donorProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your donor profile'**
  String get donorProfileTitle;

  /// No description provided for @donorProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We need a few details before you can use the app.'**
  String get donorProfileSubtitle;

  /// No description provided for @donorProfileDonorTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Donor type'**
  String get donorProfileDonorTypeLabel;

  /// No description provided for @donorProfileDonorTypeOption1.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get donorProfileDonorTypeOption1;

  /// No description provided for @donorProfileDonorTypeOption2.
  ///
  /// In en, this message translates to:
  /// **'Corporate'**
  String get donorProfileDonorTypeOption2;

  /// No description provided for @donorProfileDonorTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get donorProfileDonorTypeUnknown;

  /// No description provided for @donorProfilePhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get donorProfilePhoneLabel;

  /// No description provided for @donorProfilePhoneMaskHint.
  ///
  /// In en, this message translates to:
  /// **'0(xxx)xxx-xx-xx'**
  String get donorProfilePhoneMaskHint;

  /// No description provided for @donorProfileAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get donorProfileAddressLabel;

  /// No description provided for @donorProfileCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City (optional)'**
  String get donorProfileCityLabel;

  /// No description provided for @donorProfileCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country (optional)'**
  String get donorProfileCountryLabel;

  /// No description provided for @donorProfileOrganizationLabel.
  ///
  /// In en, this message translates to:
  /// **'Organization (optional)'**
  String get donorProfileOrganizationLabel;

  /// No description provided for @donorProfileSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get donorProfileSubmitButton;

  /// No description provided for @donorProfileValidationPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number.'**
  String get donorProfileValidationPhoneRequired;

  /// No description provided for @donorProfileValidationPhoneMask.
  ///
  /// In en, this message translates to:
  /// **'Enter the full number in format 0(xxx)xxx-xx-xx (11 digits).'**
  String get donorProfileValidationPhoneMask;

  /// No description provided for @donorProfileValidationFieldMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Must be at most {max} characters.'**
  String donorProfileValidationFieldMaxLength(int max);

  /// No description provided for @donorProfileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit donor profile'**
  String get donorProfileEditTitle;

  /// No description provided for @donorProfileEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your contact details. Donor type cannot be changed here.'**
  String get donorProfileEditSubtitle;

  /// No description provided for @donorProfileEditSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get donorProfileEditSaveButton;

  /// No description provided for @donorProfileEditSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get donorProfileEditSuccess;

  /// No description provided for @donorProfileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your donor profile.'**
  String get donorProfileLoadError;

  /// No description provided for @donorProfileReadOnlyDonorTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Donor type'**
  String get donorProfileReadOnlyDonorTypeLabel;

  /// No description provided for @profileTileEditDonorProfile.
  ///
  /// In en, this message translates to:
  /// **'Donor details'**
  String get profileTileEditDonorProfile;

  /// No description provided for @profileTileEditDonorProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Phone and address; organization for corporate donors'**
  String get profileTileEditDonorProfileSubtitle;

  /// No description provided for @homeHeroGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeHeroGreeting(String name);

  /// No description provided for @homeHeroTagline.
  ///
  /// In en, this message translates to:
  /// **'Track your impact and jump to aid requests, stock, donations, or your profile in one tap.'**
  String get homeHeroTagline;

  /// No description provided for @homeSectionShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get homeSectionShortcuts;

  /// No description provided for @homeSectionImpact.
  ///
  /// In en, this message translates to:
  /// **'Your donations'**
  String get homeSectionImpact;

  /// No description provided for @homeStatCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get homeStatCash;

  /// No description provided for @homeStatCashEmpty.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get homeStatCashEmpty;

  /// No description provided for @homeStatInKind.
  ///
  /// In en, this message translates to:
  /// **'In-kind'**
  String get homeStatInKind;

  /// No description provided for @homeStatInKindEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items yet'**
  String get homeStatInKindEmpty;

  /// No description provided for @homeStatInKindQuantity.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String homeStatInKindQuantity(int count);

  /// No description provided for @homeActivityInKindWithCount.
  ///
  /// In en, this message translates to:
  /// **'In-kind - {count} items'**
  String homeActivityInKindWithCount(int count);

  /// No description provided for @homeNotificationIconTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotificationIconTooltip;

  /// No description provided for @notificationsInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsInboxTitle;

  /// No description provided for @notificationsInboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get notificationsInboxEmpty;

  /// No description provided for @homeSectionActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent donations'**
  String get homeSectionActivity;

  /// No description provided for @homeSectionUpdates.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get homeSectionUpdates;

  /// No description provided for @homeEmptyActivity.
  ///
  /// In en, this message translates to:
  /// **'No donations yet — they will appear here.'**
  String get homeEmptyActivity;

  /// No description provided for @homeEmptyNotifications.
  ///
  /// In en, this message translates to:
  /// **'No updates yet.'**
  String get homeEmptyNotifications;

  /// No description provided for @homeLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your dashboard.'**
  String get homeLoadError;

  /// No description provided for @homeRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get homeRetry;

  /// No description provided for @homeShortcutAidSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open requests'**
  String get homeShortcutAidSubtitle;

  /// No description provided for @homeShortcutStockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse items'**
  String get homeShortcutStockSubtitle;

  /// No description provided for @homeShortcutDonationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your history'**
  String get homeShortcutDonationsSubtitle;

  /// No description provided for @homeShortcutProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Account & settings'**
  String get homeShortcutProfileSubtitle;

  /// No description provided for @donationTypeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get donationTypeCash;

  /// No description provided for @donationTypeInKind.
  ///
  /// In en, this message translates to:
  /// **'In-kind'**
  String get donationTypeInKind;

  /// No description provided for @donationStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get donationStatusPending;

  /// No description provided for @donationStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get donationStatusVerified;

  /// No description provided for @donationStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get donationStatusRejected;

  /// No description provided for @donationUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get donationUnknown;

  /// No description provided for @notificationMsg1.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get notificationMsg1;

  /// No description provided for @notificationMsg2.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get notificationMsg2;

  /// No description provided for @notificationWelcomeDonorBody.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the app. We\'re glad you\'re here—explore aid requests, inventory, and your donations.'**
  String get notificationWelcomeDonorBody;

  /// No description provided for @notificationMsg3.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get notificationMsg3;

  /// No description provided for @notificationMsg4.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get notificationMsg4;

  /// No description provided for @notificationMsg10.
  ///
  /// In en, this message translates to:
  /// **'Donation submitted'**
  String get notificationMsg10;

  /// No description provided for @notificationMsg11.
  ///
  /// In en, this message translates to:
  /// **'Donation verified'**
  String get notificationMsg11;

  /// No description provided for @notificationMsg12.
  ///
  /// In en, this message translates to:
  /// **'Donation rejected'**
  String get notificationMsg12;

  /// No description provided for @notificationMsg20.
  ///
  /// In en, this message translates to:
  /// **'Aid request'**
  String get notificationMsg20;

  /// No description provided for @notificationMsg21.
  ///
  /// In en, this message translates to:
  /// **'Aid approved'**
  String get notificationMsg21;

  /// No description provided for @notificationMsg22.
  ///
  /// In en, this message translates to:
  /// **'Distribution'**
  String get notificationMsg22;

  /// No description provided for @notificationMsg23.
  ///
  /// In en, this message translates to:
  /// **'Aid rejected'**
  String get notificationMsg23;

  /// No description provided for @notificationMsg30.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get notificationMsg30;

  /// No description provided for @notificationFallback.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get notificationFallback;

  /// No description provided for @notificationDataDonationVerifiedBodyBefore.
  ///
  /// In en, this message translates to:
  /// **'Your donation with code '**
  String get notificationDataDonationVerifiedBodyBefore;

  /// No description provided for @notificationDataDonationVerifiedBodyAfter.
  ///
  /// In en, this message translates to:
  /// **' was approved.'**
  String get notificationDataDonationVerifiedBodyAfter;

  /// No description provided for @notificationDataDonationRejectedBodyBefore.
  ///
  /// In en, this message translates to:
  /// **'Your donation with code '**
  String get notificationDataDonationRejectedBodyBefore;

  /// No description provided for @notificationDataDonationRejectedBodyAfter.
  ///
  /// In en, this message translates to:
  /// **' was not approved.'**
  String get notificationDataDonationRejectedBodyAfter;

  /// No description provided for @aidRequestsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by keyword'**
  String get aidRequestsSearchHint;

  /// No description provided for @aidRequestsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get aidRequestsEmptyTitle;

  /// No description provided for @aidRequestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get aidRequestsEmpty;

  /// No description provided for @aidRequestsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load aid requests.'**
  String get aidRequestsLoadError;

  /// No description provided for @aidRequestsItemFallback.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get aidRequestsItemFallback;

  /// No description provided for @inventorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items'**
  String get inventorySearchHint;

  /// No description provided for @inventoryCategoryHint.
  ///
  /// In en, this message translates to:
  /// **'Category filter'**
  String get inventoryCategoryHint;

  /// No description provided for @inventorySortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get inventorySortLabel;

  /// No description provided for @inventorySortRelevance.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get inventorySortRelevance;

  /// No description provided for @inventorySortNameAsc.
  ///
  /// In en, this message translates to:
  /// **'Name A–Z'**
  String get inventorySortNameAsc;

  /// No description provided for @inventorySortNameDesc.
  ///
  /// In en, this message translates to:
  /// **'Name Z–A'**
  String get inventorySortNameDesc;

  /// No description provided for @inventorySortCategoryAsc.
  ///
  /// In en, this message translates to:
  /// **'Category A–Z'**
  String get inventorySortCategoryAsc;

  /// No description provided for @inventorySortCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Category Z–A'**
  String get inventorySortCategoryDesc;

  /// No description provided for @inventoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get inventoryEmptyTitle;

  /// No description provided for @inventoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting search, category, or sort.'**
  String get inventoryEmpty;

  /// No description provided for @inventoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load inventory.'**
  String get inventoryLoadError;

  /// No description provided for @inventoryItemFallback.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get inventoryItemFallback;

  /// No description provided for @donationFABTooltip.
  ///
  /// In en, this message translates to:
  /// **'New donation'**
  String get donationFABTooltip;

  /// No description provided for @donationFilterAction.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get donationFilterAction;

  /// No description provided for @donationFilterSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get donationFilterSheetTitle;

  /// No description provided for @donationFilterStatusHeading.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get donationFilterStatusHeading;

  /// No description provided for @donationFilterTypeHeading.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get donationFilterTypeHeading;

  /// No description provided for @donationFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get donationFilterAll;

  /// No description provided for @donationFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get donationFilterPending;

  /// No description provided for @donationFilterVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get donationFilterVerified;

  /// No description provided for @donationFilterRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get donationFilterRejected;

  /// No description provided for @donationFilterCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get donationFilterCash;

  /// No description provided for @donationFilterInKind.
  ///
  /// In en, this message translates to:
  /// **'In-kind'**
  String get donationFilterInKind;

  /// No description provided for @donationFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get donationFilterApply;

  /// No description provided for @donationListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load donations.'**
  String get donationListLoadError;

  /// No description provided for @donationListEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No donations yet'**
  String get donationListEmptyTitle;

  /// No description provided for @donationListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your donations will appear here.'**
  String get donationListEmpty;

  /// No description provided for @donationListInKindLines.
  ///
  /// In en, this message translates to:
  /// **'{count} inventory lines'**
  String donationListInKindLines(int count);

  /// No description provided for @donationListTrackingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get donationListTrackingPrefix;

  /// No description provided for @donationTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown type'**
  String get donationTypeUnknown;

  /// No description provided for @donationStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown status'**
  String get donationStatusUnknown;

  /// No description provided for @donationCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New donation'**
  String get donationCreateTitle;

  /// No description provided for @donationCreateKindHeading.
  ///
  /// In en, this message translates to:
  /// **'Donation type'**
  String get donationCreateKindHeading;

  /// No description provided for @donationCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit donation'**
  String get donationCreateSubmit;

  /// No description provided for @donationCreateAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get donationCreateAmountLabel;

  /// No description provided for @donationCreateAmountHint.
  ///
  /// In en, this message translates to:
  /// **'0.00'**
  String get donationCreateAmountHint;

  /// No description provided for @donationCreateAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount.'**
  String get donationCreateAmountRequired;

  /// No description provided for @donationCreateAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount greater than zero.'**
  String get donationCreateAmountInvalid;

  /// No description provided for @donationCreateInventoryIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Inventory ID'**
  String get donationCreateInventoryIdLabel;

  /// No description provided for @donationCreateInventoryItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get donationCreateInventoryItemLabel;

  /// No description provided for @donationCreateSelectInventoryHint.
  ///
  /// In en, this message translates to:
  /// **'Search and select'**
  String get donationCreateSelectInventoryHint;

  /// No description provided for @donationCreateInventoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Select an inventory item.'**
  String get donationCreateInventoryRequired;

  /// No description provided for @donationCreateInventorySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose item'**
  String get donationCreateInventorySheetTitle;

  /// No description provided for @donationCreateInventoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load inventory.'**
  String get donationCreateInventoryLoadError;

  /// No description provided for @donationCreateInventoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items match your search.'**
  String get donationCreateInventoryEmpty;

  /// No description provided for @donationCreateQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get donationCreateQuantityLabel;

  /// No description provided for @donationCreateInventoryIdHint.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get donationCreateInventoryIdHint;

  /// No description provided for @donationCreateQuantityHint.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get donationCreateQuantityHint;

  /// No description provided for @donationCreateInventoryIdInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid inventory ID.'**
  String get donationCreateInventoryIdInvalid;

  /// No description provided for @donationCreateQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity of at least 1.'**
  String get donationCreateQuantityInvalid;

  /// No description provided for @donationCreateAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add item line'**
  String get donationCreateAddLine;

  /// No description provided for @donationCreateInKindSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Items to donate'**
  String get donationCreateInKindSectionTitle;

  /// No description provided for @donationCreateInKindSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a product from inventory and how many you’re giving. Add another line if you’re donating more than one product.'**
  String get donationCreateInKindSectionBody;

  /// No description provided for @donationCreateProductNumber.
  ///
  /// In en, this message translates to:
  /// **'Product {number}'**
  String donationCreateProductNumber(int number);

  /// No description provided for @donationCreateAddAnotherItem.
  ///
  /// In en, this message translates to:
  /// **'Add another product'**
  String get donationCreateAddAnotherItem;

  /// No description provided for @donationCreateRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get donationCreateRemoveLine;

  /// No description provided for @donationCreateInKindRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least one item line.'**
  String get donationCreateInKindRequired;

  /// No description provided for @donationCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Donation submitted'**
  String get donationCreateSuccess;

  /// No description provided for @donationDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Donation'**
  String get donationDetailTitle;

  /// No description provided for @donationDetailLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this donation.'**
  String get donationDetailLoadError;

  /// No description provided for @donationDetailAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get donationDetailAmountLabel;

  /// No description provided for @donationDetailSubmittedLabel.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get donationDetailSubmittedLabel;

  /// No description provided for @donationDetailTrackingLabel.
  ///
  /// In en, this message translates to:
  /// **'Tracking code'**
  String get donationDetailTrackingLabel;

  /// No description provided for @donationDetailTrackingCopyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get donationDetailTrackingCopyTooltip;

  /// No description provided for @donationDetailTrackingCopied.
  ///
  /// In en, this message translates to:
  /// **'Tracking code copied'**
  String get donationDetailTrackingCopied;

  /// No description provided for @donationDetailItemsHeading.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get donationDetailItemsHeading;

  /// No description provided for @donationDetailInventoryLine.
  ///
  /// In en, this message translates to:
  /// **'Inventory #{id} × {qty}'**
  String donationDetailInventoryLine(String id, String qty);

  /// No description provided for @donationDetailInventoryNameLine.
  ///
  /// In en, this message translates to:
  /// **'{name} × {qty}'**
  String donationDetailInventoryNameLine(String name, String qty);

  /// No description provided for @donationDeleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete donation'**
  String get donationDeleteLabel;

  /// No description provided for @donationDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete donation?'**
  String get donationDeleteConfirmTitle;

  /// No description provided for @donationDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This can only be done while the donation is pending.'**
  String get donationDeleteConfirmBody;

  /// No description provided for @donationDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Donation deleted'**
  String get donationDeleteSuccess;

  /// No description provided for @donationSummaryHeading.
  ///
  /// In en, this message translates to:
  /// **'Your totals'**
  String get donationSummaryHeading;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
