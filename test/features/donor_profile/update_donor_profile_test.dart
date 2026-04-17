import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/result.dart';
import 'package:ngo_donation_app/core/error/failure.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/create_donor_profile_params.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile_lookup.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/update_donor_profile_params.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/repositories/donor_repository.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/usecases/update_donor_profile.dart';

final class _FakeDonorRepository implements DonorRepository {
  _FakeDonorRepository({this.updateResult});

  AppResult<DonorProfile>? updateResult;

  @override
  Future<AppResult<DonorProfile>> createProfile(
    CreateDonorProfileParams params,
  ) {
    throw UnimplementedError();
  }

  @override
  Future<AppResult<DonorProfileLookup>> getMyProfile() {
    throw UnimplementedError();
  }

  @override
  Future<AppResult<DonorProfile>> updateProfile(
    UpdateDonorProfileParams params,
  ) async {
    return updateResult ??
        const AppResult.ok(DonorProfile(id: 1, phoneNumber: 'x'));
  }
}

void main() {
  test('UpdateDonorProfile delegates to repository', () async {
    const updated = DonorProfile(id: 2, phoneNumber: '+1');
    final uc = UpdateDonorProfile(
      _FakeDonorRepository(updateResult: const AppResult.ok(updated)),
    );
    final r = await uc.call(
      const UpdateDonorProfileParams(phoneNumber: '+1'),
    );
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull, updated);
  });

  test('UpdateDonorProfile propagates failure', () async {
    final uc = UpdateDonorProfile(
      _FakeDonorRepository(
        updateResult: const AppResult.err(ClientFailure(message: 'bad')),
      ),
    );
    final r = await uc.call(
      const UpdateDonorProfileParams(phoneNumber: '555'),
    );
    expect(r.isFailure, isTrue);
    expect(r.failureOrNull?.message, 'bad');
  });
}
