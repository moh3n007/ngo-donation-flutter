/// Client-side auth field rules (aligned with typical backend expectations).
abstract final class AuthInputRules {
  AuthInputRules._();

  static const int minPasswordLength = 8;

  /// Lightweight format check before the API runs.
  static bool isPlausibleEmail(String value) {
    return _emailRegex.hasMatch(value.trim());
  }

  static final RegExp _emailRegex = RegExp(
    r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
  );
}
