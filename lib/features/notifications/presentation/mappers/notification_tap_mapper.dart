import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../domain/notification_tap_action.dart';
import '../notification_payload_parse.dart';

/// Maps a [NotificationDto] to a [NotificationTapAction] for row taps.
///
/// [WelcomeDonorAccount] (message type 2) is read-only: no navigation.
/// Extend this when new message types should deep-link (aid request, etc.).
NotificationTapAction mapNotificationTapAction(NotificationDto dto) {
  if (dto.messageType == NotificationMessageType.number2) {
    return const NotificationTapNone();
  }

  final donationId = parseDonationIdFromNotificationPayload(
    dto.messageType,
    dto.data,
  );
  if (donationId != null) {
    return NotificationTapOpenDonation(donationId: donationId);
  }

  return const NotificationTapNone();
}
