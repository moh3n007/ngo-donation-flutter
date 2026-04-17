/// Target screen / behavior when the user taps a notification row.
///
/// Add new variants as more [NotificationMessageType] values gain navigation
/// (see [mapNotificationTapAction]).
sealed class NotificationTapAction {
  const NotificationTapAction();
}

/// No navigation; the row is display-only.
final class NotificationTapNone extends NotificationTapAction {
  const NotificationTapNone();
}

/// Open [DonationDetailScreen] for the given backend donation id.
final class NotificationTapOpenDonation extends NotificationTapAction {
  const NotificationTapOpenDonation({required this.donationId});

  final int donationId;
}
