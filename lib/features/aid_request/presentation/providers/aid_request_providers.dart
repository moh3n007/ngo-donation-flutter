import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/aid_request_remote_datasource.dart';
import '../../data/mappers/aid_request_mapper.dart';
import '../../data/repositories/aid_request_repository_impl.dart';
import '../../domain/repositories/aid_request_repository.dart';
import '../../domain/usecases/get_aid_requests.dart';

final aidRequestMapperProvider = Provider<AidRequestMapper>((ref) {
  return AidRequestMapper();
});

final aidRequestRepositoryProvider = Provider<AidRequestRepository>((ref) {
  return AidRequestRepositoryImpl(
    remote: ref.watch(aidRequestRemoteDataSourceProvider),
    mapper: ref.watch(aidRequestMapperProvider),
  );
});

final getAidRequestsUseCaseProvider = Provider<GetAidRequests>((ref) {
  return GetAidRequests(ref.watch(aidRequestRepositoryProvider));
});
