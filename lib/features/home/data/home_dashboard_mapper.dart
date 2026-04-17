import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../core/data/donation_list_page_parsed.dart';
import '../../../core/data/donor_donations_summary_parsed.dart';
import '../presentation/models/home_dashboard_data.dart';

int? _discFromNotificationMessageType(NotificationMessageType? m) =>
    m == null ? null : int.tryParse(m.value);

HomeDashboardData mapHomeDashboardData({
  DonorDonationsSummaryParsed? summary,
  NotificationDtoPagedResultDto? notificationsPage,
  DonationListPageParsed? donationsPage,
}) {
  final inKind = (summary?.inKindLines ?? [])
      .map(
        (e) => HomeInKindLineUi(
          itemName: e.itemName,
          category: e.category,
          quantity: e.quantity,
        ),
      )
      .toList();

  final donationItems = donationsPage?.items ?? [];
  final recentDonations = <HomeDonationRaw>[];
  for (final d in donationItems) {
    recentDonations.add(
      HomeDonationRaw(
        id: d.id,
        typeValue: d.typeValue,
        statusValue: d.statusValue,
        amount: d.amount,
        currencySymbol: d.currencyDisplay,
        submittedAt: d.transactionDate,
        inKindLineCount: d.inKindLineCount,
      ),
    );
  }

  final notifs = notificationsPage?.items ?? [];
  final notificationRows = <HomeNotificationRaw>[];
  for (final n in notifs) {
    final id = n.id;
    if (id == null) {
      continue;
    }
    notificationRows.add(
      HomeNotificationRaw(
        id: id,
        messageTypeValue: _discFromNotificationMessageType(n.messageType),
        body: n.data,
        isRead: n.isRead ?? true,
        createdAt: n.createdAt,
      ),
    );
  }

  return HomeDashboardData(
    cashAmount: summary?.cashAmount,
    currencySymbol: summary?.currencyDisplay,
    inKindLines: inKind,
    donationTotalCount: donationsPage?.totalCount ?? recentDonations.length,
    recentDonations: recentDonations,
    notifications: notificationRows,
  );
}
