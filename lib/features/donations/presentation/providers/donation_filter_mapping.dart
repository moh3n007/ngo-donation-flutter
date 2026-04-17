import '../../domain/entities/donation_enums.dart';
import '../state/donation_state.dart';

DonationStatusKind? statusKindFrom(DonationStatusFilter f) {
  switch (f) {
    case DonationStatusFilter.all:
      return null;
    case DonationStatusFilter.pending:
      return DonationStatusKind.pending;
    case DonationStatusFilter.verified:
      return DonationStatusKind.verified;
    case DonationStatusFilter.rejected:
      return DonationStatusKind.rejected;
  }
}

DonationTypeKind? typeKindFrom(DonationTypeFilter f) {
  switch (f) {
    case DonationTypeFilter.all:
      return null;
    case DonationTypeFilter.cash:
      return DonationTypeKind.cash;
    case DonationTypeFilter.inKind:
      return DonationTypeKind.inKind;
  }
}
