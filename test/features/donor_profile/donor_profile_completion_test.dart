import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/donor_profile_completion.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile.dart';

void main() {
  test('isDonorProfileComplete requires 11-digit phone starting with 0', () {
    expect(
      isDonorProfileComplete(
        const DonorProfile(id: 1, phoneNumber: '05551234567'),
      ),
      isTrue,
    );
    expect(
      isDonorProfileComplete(
        const DonorProfile(id: 1, phoneNumber: '0(555)123-45-67'),
      ),
      isTrue,
    );
    expect(
      isDonorProfileComplete(const DonorProfile(id: 1, phoneNumber: '5551234')),
      isFalse,
    );
    expect(
      isDonorProfileComplete(const DonorProfile(id: 1, phoneNumber: '')),
      isFalse,
    );
    expect(
      isDonorProfileComplete(const DonorProfile(id: 1, phoneNumber: '   ')),
      isFalse,
    );
    expect(
      isDonorProfileComplete(const DonorProfile(id: 1)),
      isFalse,
    );
  });
}
