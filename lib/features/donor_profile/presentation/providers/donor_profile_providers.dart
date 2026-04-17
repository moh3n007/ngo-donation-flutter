import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/donor_remote_datasource.dart';
import '../../data/mappers/donor_profile_mapper.dart';
import '../../data/repositories/donor_repository_impl.dart';
import '../../domain/repositories/donor_repository.dart';
import '../../domain/usecases/create_donor_profile.dart';
import '../../domain/usecases/get_donor_profile.dart';
import '../../domain/usecases/update_donor_profile.dart';

final donorProfileMapperProvider = Provider<DonorProfileMapper>((ref) {
  return DonorProfileMapper();
});

final donorRepositoryProvider = Provider<DonorRepository>((ref) {
  return DonorRepositoryImpl(
    remote: ref.watch(donorRemoteDataSourceProvider),
    mapper: ref.watch(donorProfileMapperProvider),
  );
});

final getDonorProfileUseCaseProvider = Provider<GetDonorProfile>((ref) {
  return GetDonorProfile(ref.watch(donorRepositoryProvider));
});

final createDonorProfileUseCaseProvider = Provider<CreateDonorProfile>((ref) {
  return CreateDonorProfile(ref.watch(donorRepositoryProvider));
});

final updateDonorProfileUseCaseProvider = Provider<UpdateDonorProfile>((ref) {
  return UpdateDonorProfile(ref.watch(donorRepositoryProvider));
});
