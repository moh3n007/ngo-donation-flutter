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

  @override
  String homeHeroGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeHeroTagline =>
      'Track your impact and jump to aid requests, stock, donations, or your profile in one tap.';

  @override
  String get homeSectionShortcuts => 'Shortcuts';

  @override
  String get homeSectionImpact => 'Your donations';

  @override
  String get homeStatCash => 'Cash';

  @override
  String get homeStatCashEmpty => '—';

  @override
  String get homeStatInKind => 'In-kind';

  @override
  String get homeStatInKindEmpty => 'No items yet';

  @override
  String homeStatInKindQuantity(int count) {
    return '$count items';
  }

  @override
  String homeActivityInKindWithCount(int count) {
    return 'In-kind - $count items';
  }

  @override
  String get homeNotificationIconTooltip => 'Notifications';

  @override
  String get notificationsInboxTitle => 'Notifications';

  @override
  String get notificationsInboxEmpty => 'No notifications yet.';

  @override
  String get homeSectionActivity => 'Recent donations';

  @override
  String get homeSectionUpdates => 'Updates';

  @override
  String get homeEmptyActivity => 'No donations yet — they will appear here.';

  @override
  String get homeEmptyNotifications => 'No updates yet.';

  @override
  String get homeLoadError => 'Could not load your dashboard.';

  @override
  String get homeRetry => 'Retry';

  @override
  String get homeShortcutAidSubtitle => 'Open requests';

  @override
  String get homeShortcutStockSubtitle => 'Browse items';

  @override
  String get homeShortcutDonationsSubtitle => 'Your history';

  @override
  String get homeShortcutProfileSubtitle => 'Account & settings';

  @override
  String get donationTypeCash => 'Cash';

  @override
  String get donationTypeInKind => 'In-kind';

  @override
  String get donationStatusPending => 'Pending';

  @override
  String get donationStatusVerified => 'Verified';

  @override
  String get donationStatusRejected => 'Rejected';

  @override
  String get donationUnknown => 'Unknown';

  @override
  String get notificationMsg1 => 'Registration';

  @override
  String get notificationMsg2 => 'Welcome';

  @override
  String get notificationWelcomeDonorBody =>
      'Welcome to the app. We\'re glad you\'re here—explore aid requests, inventory, and your donations.';

  @override
  String get notificationMsg3 => 'Account';

  @override
  String get notificationMsg4 => 'Role';

  @override
  String get notificationMsg10 => 'Donation submitted';

  @override
  String get notificationMsg11 => 'Donation verified';

  @override
  String get notificationMsg12 => 'Donation rejected';

  @override
  String get notificationMsg20 => 'Aid request';

  @override
  String get notificationMsg21 => 'Aid approved';

  @override
  String get notificationMsg22 => 'Distribution';

  @override
  String get notificationMsg23 => 'Aid rejected';

  @override
  String get notificationMsg30 => 'Delivered';

  @override
  String get notificationFallback => 'Update';

  @override
  String get notificationDataDonationVerifiedBodyBefore =>
      'Your donation with code ';

  @override
  String get notificationDataDonationVerifiedBodyAfter => ' was approved.';

  @override
  String get notificationDataDonationRejectedBodyBefore =>
      'Your donation with code ';

  @override
  String get notificationDataDonationRejectedBodyAfter => ' was not approved.';

  @override
  String get aidRequestsSearchHint => 'Search by keyword';

  @override
  String get aidRequestsEmptyTitle => 'No requests yet';

  @override
  String get aidRequestsEmpty => 'Try a different search term.';

  @override
  String get aidRequestsLoadError => 'Could not load aid requests.';

  @override
  String get aidRequestsItemFallback => '—';

  @override
  String get inventorySearchHint => 'Search items';

  @override
  String get inventoryCategoryHint => 'Category filter';

  @override
  String get inventorySortLabel => 'Sort';

  @override
  String get inventorySortRelevance => 'Default';

  @override
  String get inventorySortNameAsc => 'Name A–Z';

  @override
  String get inventorySortNameDesc => 'Name Z–A';

  @override
  String get inventorySortCategoryAsc => 'Category A–Z';

  @override
  String get inventorySortCategoryDesc => 'Category Z–A';

  @override
  String get inventoryEmptyTitle => 'No items found';

  @override
  String get inventoryEmpty => 'Try adjusting search, category, or sort.';

  @override
  String get inventoryLoadError => 'Could not load inventory.';

  @override
  String get inventoryItemFallback => '—';

  @override
  String get donationFABTooltip => 'New donation';

  @override
  String get donationFilterAction => 'Filter';

  @override
  String get donationFilterSheetTitle => 'Filters';

  @override
  String get donationFilterStatusHeading => 'Status';

  @override
  String get donationFilterTypeHeading => 'Type';

  @override
  String get donationFilterAll => 'All';

  @override
  String get donationFilterPending => 'Pending';

  @override
  String get donationFilterVerified => 'Verified';

  @override
  String get donationFilterRejected => 'Rejected';

  @override
  String get donationFilterCash => 'Cash';

  @override
  String get donationFilterInKind => 'In-kind';

  @override
  String get donationFilterApply => 'Apply';

  @override
  String get donationListLoadError => 'Could not load donations.';

  @override
  String get donationListEmptyTitle => 'No donations yet';

  @override
  String get donationListEmpty => 'Your donations will appear here.';

  @override
  String donationListInKindLines(int count) {
    return '$count inventory lines';
  }

  @override
  String get donationListTrackingPrefix => 'Code';

  @override
  String get donationTypeUnknown => 'Unknown type';

  @override
  String get donationStatusUnknown => 'Unknown status';

  @override
  String get donationCreateTitle => 'New donation';

  @override
  String get donationCreateKindHeading => 'Donation type';

  @override
  String get donationCreateSubmit => 'Submit donation';

  @override
  String get donationCreateAmountLabel => 'Amount';

  @override
  String get donationCreateAmountHint => '0.00';

  @override
  String get donationCreateAmountRequired => 'Enter an amount.';

  @override
  String get donationCreateAmountInvalid =>
      'Enter a valid amount greater than zero.';

  @override
  String get donationCreateInventoryIdLabel => 'Inventory ID';

  @override
  String get donationCreateInventoryItemLabel => 'Item';

  @override
  String get donationCreateSelectInventoryHint => 'Search and select';

  @override
  String get donationCreateInventoryRequired => 'Select an inventory item.';

  @override
  String get donationCreateInventorySheetTitle => 'Choose item';

  @override
  String get donationCreateInventoryLoadError => 'Could not load inventory.';

  @override
  String get donationCreateInventoryEmpty => 'No items match your search.';

  @override
  String get donationCreateQuantityLabel => 'Quantity';

  @override
  String get donationCreateInventoryIdHint => 'ID';

  @override
  String get donationCreateQuantityHint => 'Qty';

  @override
  String get donationCreateInventoryIdInvalid => 'Enter a valid inventory ID.';

  @override
  String get donationCreateQuantityInvalid => 'Enter a quantity of at least 1.';

  @override
  String get donationCreateAddLine => 'Add item line';

  @override
  String get donationCreateInKindSectionTitle => 'Items to donate';

  @override
  String get donationCreateInKindSectionBody =>
      'Choose a product from inventory and how many you’re giving. Add another line if you’re donating more than one product.';

  @override
  String donationCreateProductNumber(int number) {
    return 'Product $number';
  }

  @override
  String get donationCreateAddAnotherItem => 'Add another product';

  @override
  String get donationCreateRemoveLine => 'Remove';

  @override
  String get donationCreateInKindRequired => 'Add at least one item line.';

  @override
  String get donationCreateSuccess => 'Donation submitted';

  @override
  String get donationDetailTitle => 'Donation';

  @override
  String get donationDetailLoadError => 'Could not load this donation.';

  @override
  String get donationDetailAmountLabel => 'Amount';

  @override
  String get donationDetailSubmittedLabel => 'Submitted';

  @override
  String get donationDetailTrackingLabel => 'Tracking code';

  @override
  String get donationDetailTrackingCopyTooltip => 'Copy to clipboard';

  @override
  String get donationDetailTrackingCopied => 'Tracking code copied';

  @override
  String get donationDetailItemsHeading => 'Items';

  @override
  String donationDetailInventoryLine(String id, String qty) {
    return 'Inventory #$id × $qty';
  }

  @override
  String donationDetailInventoryNameLine(String name, String qty) {
    return '$name × $qty';
  }

  @override
  String get donationDeleteLabel => 'Delete donation';

  @override
  String get donationDeleteConfirmTitle => 'Delete donation?';

  @override
  String get donationDeleteConfirmBody =>
      'This can only be done while the donation is pending.';

  @override
  String get donationDeleteSuccess => 'Donation deleted';

  @override
  String get donationSummaryHeading => 'Your totals';

  @override
  String get commonCancel => 'Cancel';
}
