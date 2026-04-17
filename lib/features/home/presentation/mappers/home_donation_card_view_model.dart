import '../../../donations/presentation/models/donation_card_view_model.dart';
import '../models/home_dashboard_data.dart';

extension HomeDonationRawCardViewModel on HomeDonationRaw {
  DonationCardViewModel get asDonationCardViewModel {
    return DonationCardViewModel(
      id: id,
      typeValue: typeValue,
      statusValue: statusValue,
      amount: amount,
      currencyLabel: currencySymbol,
      submittedAt: submittedAt,
      inKindLineCount: inKindLineCount,
      trackingCode: null,
    );
  }
}
