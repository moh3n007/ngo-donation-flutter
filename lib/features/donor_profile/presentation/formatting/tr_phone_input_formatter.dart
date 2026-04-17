import 'package:flutter/services.dart';

import '../../domain/tr_phone_mask.dart';

/// Keeps input aligned with [TrPhoneMask.formatDigits] while typing or pasting.
final class TrPhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final formatted = TrPhoneMask.formatDigits(newValue.text);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
