import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/features/auth/presentation/validation/auth_input_rules.dart';

void main() {
  test('isPlausibleEmail accepts common addresses', () {
    expect(AuthInputRules.isPlausibleEmail('a@b.co'), isTrue);
    expect(AuthInputRules.isPlausibleEmail(' user@example.com '), isTrue);
  });

  test('isPlausibleEmail rejects invalid input', () {
    expect(AuthInputRules.isPlausibleEmail(''), isFalse);
    expect(AuthInputRules.isPlausibleEmail('nope'), isFalse);
    expect(AuthInputRules.isPlausibleEmail('@x.com'), isFalse);
    expect(AuthInputRules.isPlausibleEmail('a@b'), isFalse);
  });

  test('minPasswordLength is 8', () {
    expect(AuthInputRules.minPasswordLength, 8);
  });
}
