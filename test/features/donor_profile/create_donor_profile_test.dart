import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/result.dart';
import 'package:ngo_donation_app/core/error/failure.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/create_donor_profile_params.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile_lookup.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/update_donor_profile_params.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/repositories/donor_repository.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/usecases/create_donor_profile.dart';

final class _FakeDonorRepository implements DonorRepository {
  _FakeDonorRepository({this.createResult});

  AppResult<DonorProfile>? createResult;

  @override
  Future<AppResult<DonorProfile>> createProfile(
    CreateDonorProfileParams params,
  ) async {
    return createResult ??
        const AppResult.ok(DonorProfile(id: 1));
  }

  @override
  Future<AppResult<DonorProfileLookup>> getMyProfile() {
    throw UnimplementedError();
  }

  @override
  Future<AppResult<DonorProfile>> updateProfile(UpdateDonorProfileParams params) {
    throw UnimplementedError();
  }
}

void main() {
  test('CreateDonorProfile delegates to repository', () async {
    const created = DonorProfile(id: 99, city: 'Ankara');
    final uc = CreateDonorProfile(
      _FakeDonorRepository(createResult: const AppResult.ok(created)),
    );
    final params = CreateDonorProfileParams(
      donorTypeDiscriminator: 1,
      phoneNumber: '555',
    );
    final r = await uc.call(params);
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull, created);
  });

  test('CreateDonorProfile propagates failure', () async {
    final uc = CreateDonorProfile(
      _FakeDonorRepository(
        createResult: const AppResult.err(ClientFailure(message: 'conflict')),
      ),
    );
    final r = await uc.call(
      CreateDonorProfileParams(
        donorTypeDiscriminator: 2,
        phoneNumber: '555',
      ),
    );
    expect(r.isFailure, isTrue);
    expect(r.failureOrNull?.message, 'conflict');
  });
}
