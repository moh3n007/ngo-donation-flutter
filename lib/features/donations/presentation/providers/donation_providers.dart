import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/donation_remote_datasource.dart';
import '../../data/mappers/donation_mapper.dart';
import '../../data/repositories/donation_repository_impl.dart';
import '../../domain/repositories/donation_repository.dart';
import '../../domain/usecases/create_donation.dart';
import '../../domain/usecases/delete_donation.dart';
import '../../domain/usecases/get_donation_details.dart';
import '../../domain/usecases/get_donations.dart';
import '../../domain/usecases/get_donations_summary.dart';

final donationMapperProvider = Provider<DonationMapper>((ref) {
  return DonationMapper();
});

final donationRepositoryProvider = Provider<DonationRepository>((ref) {
  return DonationRepositoryImpl(
    remote: ref.watch(donationRemoteDataSourceProvider),
    mapper: ref.watch(donationMapperProvider),
  );
});

final getDonationsUseCaseProvider = Provider<GetDonations>((ref) {
  return GetDonations(ref.watch(donationRepositoryProvider));
});

final getDonationDetailsUseCaseProvider = Provider<GetDonationDetails>((ref) {
  return GetDonationDetails(ref.watch(donationRepositoryProvider));
});

final getDonationsSummaryUseCaseProvider = Provider<GetDonationsSummary>((ref) {
  return GetDonationsSummary(ref.watch(donationRepositoryProvider));
});

final createDonationUseCaseProvider = Provider<CreateDonation>((ref) {
  return CreateDonation(ref.watch(donationRepositoryProvider));
});

final deleteDonationUseCaseProvider = Provider<DeleteDonation>((ref) {
  return DeleteDonation(ref.watch(donationRepositoryProvider));
});
