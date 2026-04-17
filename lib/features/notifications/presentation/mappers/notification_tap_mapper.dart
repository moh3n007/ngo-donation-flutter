import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../domain/notification_tap_action.dart';
import '../notification_payload_parse.dart';

/// Maps a [NotificationDto] to a [NotificationTapAction] for row taps.
///
/// Extend this when new message types should deep-link (aid request, etc.).
NotificationTapAction mapNotificationTapAction(NotificationDto dto) {
  final donationId = parseDonationIdFromNotificationPayload(
    dto.messageType,
    dto.data,
  );
  if (donationId != null) {
    return NotificationTapOpenDonation(donationId: donationId);
  }

  return const NotificationTapNone();
}
