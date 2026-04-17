import 'package:flutter/material.dart';

import '../../../app/router.dart';
import '../../donations/presentation/screens/donation_detail_screen.dart';
import '../domain/notification_tap_action.dart';

/// Performs navigation for [NotificationTapAction] (e.g. from the inbox list).
Future<void> navigateForNotificationTap(
  BuildContext context,
  NotificationTapAction action,
) async {
  switch (action) {
    case NotificationTapNone():
      return;
    case NotificationTapOpenDonation(:final donationId):
      await Navigator.of(context, rootNavigator: true).push<void>(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: AppRoutes.donationDetail),
          builder: (BuildContext context) =>
              DonationDetailScreen(donationId: donationId),
        ),
      );
  }
}
