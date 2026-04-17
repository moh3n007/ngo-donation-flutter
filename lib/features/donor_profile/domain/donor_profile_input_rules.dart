/// Shared client-side limits for donor profile fields (create + update).
/// Phone uses a fixed 11-digit Turkish-style mask (`tr_phone_mask.dart`).
abstract final class DonorProfileInputRules {
  DonorProfileInputRules._();

  static const int maxAddressLength = 500;
  static const int maxCityLength = 100;
  static const int maxCountryLength = 100;
  static const int maxOrganizationLength = 200;
}
