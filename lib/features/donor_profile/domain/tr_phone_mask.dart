/// Turkish-style display mask `0(xxx)xxx-xx-xx` (11 digits; see `docs/domain-decisions.md`).
abstract final class TrPhoneMask {
  TrPhoneMask._();

  static const int requiredDigitsLength = 11;

  /// Masked string length when complete (e.g. `0(555)123-45-67`).
  static const int maskedLength = 15;

  static final RegExp completeMaskedPattern = RegExp(
    r'^0\(\d{3}\)\d{3}-\d{2}-\d{2}$',
  );

  static String stripToDigits(String input) =>
      input.replaceAll(RegExp(r'\D'), '');

  /// `true` when there are exactly 11 digits and the number starts with `0`.
  static bool isComplete(String? maskedOrPlain) {
    final d = stripToDigits(maskedOrPlain ?? '');
    return d.length == requiredDigitsLength && d.startsWith('0');
  }

  /// Formats up to [requiredDigitsLength] digits into `0(xxx)xxx-xx-xx`.
  static String formatDigits(String rawDigits) {
    var digits = stripToDigits(rawDigits);
    if (digits.isEmpty) {
      return '';
    }
    if (digits.length > requiredDigitsLength) {
      digits = digits.substring(0, requiredDigitsLength);
    }
    if (!digits.startsWith('0')) {
      digits = '0$digits';
      if (digits.length > requiredDigitsLength) {
        digits = digits.substring(0, requiredDigitsLength);
      }
    }

    final d = digits;
    final buf = StringBuffer()..write(d[0]);
    if (d.length == 1) {
      return buf.toString();
    }
    buf.write('(');
    final parenEnd = d.length < 4 ? d.length : 4;
    buf.write(d.substring(1, parenEnd));
    if (d.length <= 4) {
      return buf.toString();
    }
    buf.write(')');
    final blockEnd = d.length < 7 ? d.length : 7;
    buf.write(d.substring(4, blockEnd));
    if (d.length <= 7) {
      return buf.toString();
    }
    buf.write('-');
    final dash1End = d.length < 9 ? d.length : 9;
    buf.write(d.substring(7, dash1End));
    if (d.length <= 9) {
      return buf.toString();
    }
    buf.write('-');
    buf.write(d.substring(9));
    return buf.toString();
  }

  /// Digits only, for API requests (no mask characters).
  static String digitsForApi(String maskedOrPlain) => stripToDigits(maskedOrPlain);

  /// Normalizes values from the backend or user paste into masked form when possible.
  static String normalizeIncoming(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return '';
    }
    var digits = stripToDigits(raw);
    if (digits.startsWith('90') && digits.length >= 12) {
      digits = '0${digits.substring(2)}';
    } else if (digits.length == 10 && digits.startsWith('5')) {
      digits = '0$digits';
    }
    return formatDigits(digits);
  }
}
