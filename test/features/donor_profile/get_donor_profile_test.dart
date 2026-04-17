import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/result.dart';
import 'package:ngo_donation_app/core/error/failure.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/create_donor_profile_params.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/donor_profile_lookup.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/entities/update_donor_profile_params.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/repositories/donor_repository.dart';
import 'package:ngo_donation_app/features/donor_profile/domain/usecases/get_donor_profile.dart';

final class _FakeDonorRepository implements DonorRepository {
  _FakeDonorRepository({this.lookupResult});

  AppResult<DonorProfileLookup>? lookupResult;

  @override
  Future<AppResult<DonorProfile>> createProfile(
    CreateDonorProfileParams params,
  ) {
    throw UnimplementedError();
  }

  @override
  Future<AppResult<DonorProfileLookup>> getMyProfile() async {
    return lookupResult ??
        const AppResult.ok(DonorProfileMissing());
  }

  @override
  Future<AppResult<DonorProfile>> updateProfile(UpdateDonorProfileParams params) {
    throw UnimplementedError();
  }
}

void main() {
  test('GetDonorProfile returns repository result when profile missing', () async {
    const lookup = DonorProfileMissing();
    final uc = GetDonorProfile(
      _FakeDonorRepository(lookupResult: const AppResult.ok(lookup)),
    );
    final r = await uc.call();
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull, const DonorProfileMissing());
  });

  test('GetDonorProfile returns repository result when profile found', () async {
    const profile = DonorProfile(id: 1, phoneNumber: 'x');
    const lookup = DonorProfileFound(profile);
    final uc = GetDonorProfile(
      _FakeDonorRepository(lookupResult: const AppResult.ok(lookup)),
    );
    final r = await uc.call();
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull, const DonorProfileFound(profile));
  });

  test('GetDonorProfile propagates failure', () async {
    final uc = GetDonorProfile(
      _FakeDonorRepository(
        lookupResult: const AppResult.err(ClientFailure(message: 'network')),
      ),
    );
    final r = await uc.call();
    expect(r.isFailure, isTrue);
    expect(r.failureOrNull?.message, 'network');
  });
}
