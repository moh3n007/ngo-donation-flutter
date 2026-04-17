import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/base_api_service.dart';

final donorRemoteDataSourceProvider = Provider<DonorRemoteDataSource>((ref) {
  return DonorRemoteDataSource(ref.watch(ngoApiClientProvider));
});

final class DonorRemoteDataSource extends BaseApiService {
  DonorRemoteDataSource(super.client);

  /// Returns `null` when the profile does not exist (HTTP 404).
  Future<DonorProfileResponseDto?> fetchMyProfileOrNull() async {
    try {
      return await invokeData(() => client.donor.apiDonorMeGet());
    } on ClientFailure catch (e) {
      if (e.statusCode == 404) {
        return null;
      }
      rethrow;
    }
  }

  Future<DonorProfileResponseDto> createProfile(
    CreateDonorProfileRequestDto dto,
  ) {
    return invokeData(
      () => client.donor.apiDonorPost(createDonorProfileRequestDto: dto),
    );
  }

  Future<DonorProfileResponseDto> updateProfile(
    UpdateDonorProfileRequestDto dto,
  ) {
    return invokeData(
      () => client.donor.apiDonorMePut(updateDonorProfileRequestDto: dto),
    );
  }
}
