import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/features/auth/domain/entities/auth_user.dart';

void main() {
  test('AuthUser JSON roundtrip', () {
    const user = AuthUser(id: 1, fullName: 'Test User', email: 'a@b.com');
    final restored = AuthUser.tryParseJsonString(user.toJsonString());
    expect(restored, isNotNull);
    expect(restored!.id, user.id);
    expect(restored.fullName, user.fullName);
    expect(restored.email, user.email);
  });
}
