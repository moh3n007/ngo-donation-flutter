import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/tr_phone_mask.dart';

void main() {
  test('formatDigits builds 0(xxx)xxx-xx-xx', () {
    expect(
      TrPhoneMask.formatDigits('05551234567'),
      '0(555)123-45-67',
    );
  });

  test('isComplete requires 11 digits starting with 0', () {
    expect(TrPhoneMask.isComplete('0(555)123-45-67'), isTrue);
    expect(TrPhoneMask.isComplete('05551234567'), isTrue);
    expect(TrPhoneMask.isComplete('0(555)123-45-6'), isFalse);
    expect(TrPhoneMask.isComplete('15551234567'), isFalse);
  });

  test('normalizeIncoming handles +90 prefix', () {
    expect(
      TrPhoneMask.normalizeIncoming('+90 555 123 45 67'),
      '0(555)123-45-67',
    );
  });

  test('normalizeIncoming prepends 0 to 10-digit mobile', () {
    expect(
      TrPhoneMask.normalizeIncoming('5551234567'),
      '0(555)123-45-67',
    );
  });
}
