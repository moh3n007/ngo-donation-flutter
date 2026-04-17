import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/domain/result.dart';
import '../../../../core/repositories/base_repository.dart';
import '../../domain/entities/create_donor_profile_params.dart';
import '../../domain/entities/donor_profile.dart';
import '../../domain/entities/donor_profile_lookup.dart';
import '../../domain/entities/update_donor_profile_params.dart';
import '../../domain/repositories/donor_repository.dart';
import '../datasources/donor_remote_datasource.dart';
import '../mappers/donor_profile_mapper.dart';

final class DonorRepositoryImpl extends BaseRepository implements DonorRepository {
  DonorRepositoryImpl({
    required DonorRemoteDataSource remote,
    required DonorProfileMapper mapper,
  }) : _remote = remote,
       _mapper = mapper;

  final DonorRemoteDataSource _remote;
  final DonorProfileMapper _mapper;

  @override
  Future<AppResult<DonorProfileLookup>> getMyProfile() {
    return guard(() async {
      final dto = await _remote.fetchMyProfileOrNull();
      if (dto == null) {
        return const DonorProfileMissing();
      }
      return DonorProfileFound(_mapper.mapDto(dto));
    });
  }

  @override
  Future<AppResult<DonorProfile>> createProfile(CreateDonorProfileParams params) {
    return guard(() async {
      final donorType = _donorTypeFromDiscriminator(params.donorTypeDiscriminator);
      final dto = await _remote.createProfile(
        CreateDonorProfileRequestDto(
          donorType: donorType,
          phoneNumber: params.phoneNumber.trim(),
          address: _trimOrNull(params.address),
          city: _trimOrNull(params.city),
          country: _trimOrNull(params.country),
          organizationName: _trimOrNull(params.organizationName),
        ),
      );
      return _mapper.mapDto(dto);
    });
  }

  @override
  Future<AppResult<DonorProfile>> updateProfile(UpdateDonorProfileParams params) {
    return guard(() async {
      final dto = await _remote.updateProfile(
        UpdateDonorProfileRequestDto(
          phoneNumber: params.phoneNumber.trim(),
          address: _trimOrNull(params.address),
          city: _trimOrNull(params.city),
          country: _trimOrNull(params.country),
          organizationName: _trimOrNull(params.organizationName),
        ),
      );
      return _mapper.mapDto(dto);
    });
  }

  DonorType _donorTypeFromDiscriminator(int value) {
    return switch (value) {
      1 => DonorType.number1,
      2 => DonorType.number2,
      _ => throw ArgumentError.value(value, 'donorTypeDiscriminator'),
    };
  }

  String? _trimOrNull(String? value) {
    final t = value?.trim();
    if (t == null || t.isEmpty) {
      return null;
    }
    return t;
  }
}
