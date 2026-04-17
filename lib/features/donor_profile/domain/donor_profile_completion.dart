import 'entities/donor_profile.dart';
import 'tr_phone_mask.dart';

/// App-side definition of a "complete" donor profile for routing (see `docs/domain-decisions.md`).
bool isDonorProfileComplete(DonorProfile profile) {
  return TrPhoneMask.isComplete(profile.phoneNumber ?? '');
}
