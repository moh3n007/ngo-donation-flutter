class HomeInKindLineUi {
  const HomeInKindLineUi({
    required this.itemName,
    required this.category,
    required this.quantity,
  });

  final String itemName;
  final String category;
  final int quantity;
}

/// Aggregated API data for the home tab (values only; labels added in UI with l10n).
class HomeDashboardData {
  const HomeDashboardData({
    required this.cashAmount,
    required this.currencySymbol,
    required this.inKindLines,
    required this.donationTotalCount,
    required this.recentDonations,
    required this.notifications,
  });

  final double? cashAmount;

  /// Short currency label for display (e.g. TRY).
  final String? currencySymbol;

  final List<HomeInKindLineUi> inKindLines;

  final int donationTotalCount;

  final List<HomeDonationRaw> recentDonations;

  final List<HomeNotificationRaw> notifications;
}

class HomeDonationRaw {
  const HomeDonationRaw({
    required this.id,
    required this.typeValue,
    required this.statusValue,
    required this.amount,
    required this.currencySymbol,
    required this.submittedAt,
    required this.inKindLineCount,
  });

  final int id;

  /// Backend donation type discriminator: 1 = cash, 2 = in-kind.
  final int? typeValue;

  /// 1 = pending, 2 = verified, 3 = rejected.
  final int? statusValue;

  final double? amount;
  final String? currencySymbol;
  final DateTime? submittedAt;

  /// Number of inventory lines in this donation (`items` length); in-kind only.
  final int? inKindLineCount;
}

class HomeNotificationRaw {
  const HomeNotificationRaw({
    required this.id,
    required this.messageTypeValue,
    required this.body,
    required this.isRead,
    required this.createdAt,
  });

  final int id;

  /// NotificationMessageType numeric value when known.
  final int? messageTypeValue;

  final String? body;
  final bool isRead;
  final DateTime? createdAt;
}
