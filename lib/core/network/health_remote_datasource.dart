import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../di/providers.dart';
import 'base_api_service.dart';

final healthRemoteDataSourceProvider = Provider<HealthRemoteDataSource>((ref) {
  return HealthRemoteDataSource(ref.watch(ngoApiClientProvider));
});

/// Diagnostic calls to the backend health endpoint (data layer only).
final class HealthRemoteDataSource extends BaseApiService {
  HealthRemoteDataSource(super.client);

  Future<HealthResponseDto> fetchHealth() {
    return invokeData(() => client.health.apiHealthGet());
  }
}
