import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../domain/notification_tap_action.dart';
import '../mappers/notification_tap_mapper.dart';
import '../notification_data_formatter.dart';
import '../notification_tap_navigation.dart';

/// Single notification row in [NotificationsListView].
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.locale,
  });

  final NotificationDto notification;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final msgType = notification.messageType;
    final read = notification.isRead == true;
    final visual = notificationMessageVisual(scheme, msgType);
    final title = notificationMessageTitle(l10n, msgType);
    final body = formatNotificationDataBody(l10n, msgType, notification.data);
    final hasBody = switch (body) {
      NotificationBodyPlain(:final text) => text.isNotEmpty,
      NotificationBodyDonation() => true,
    };

    final tapAction = mapNotificationTapAction(notification);
    final borderRadius = BorderRadius.circular(20);
    final VoidCallback? onTap = switch (tapAction) {
      NotificationTapNone() => null,
      NotificationTapOpenDonation() => () => navigateForNotificationTap(
        context,
        tapAction,
      ),
    };

    return Material(
      elevation: read ? 0 : 0.5,
      shadowColor: scheme.shadow.withValues(alpha: 0.12),
      color: read
          ? scheme.surfaceContainerHighest.withValues(alpha: 0.45)
          : scheme.surfaceContainerHighest.withValues(alpha: 0.85),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: BorderSide(
          color: read
              ? scheme.outlineVariant.withValues(alpha: 0.25)
              : visual.accent.withValues(alpha: 0.45),
          width: read ? 1 : 1.2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 5,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        visual.accent,
                        visual.accent.withValues(alpha: 0.65),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: visual.accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                visual.icon,
                                size: 22,
                                color: visual.accent,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: visual.accent.withValues(
                                            alpha: 0.12,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Text(
                                          title,
                                          style: textTheme.labelLarge?.copyWith(
                                            color: visual.accent,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                      ),
                                      if (!read)
                                        Container(
                                          width: 8,
                                          height: 8,
                                          margin: const EdgeInsets.only(
                                            left: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: scheme.primary,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                  if (hasBody) ...[
                                    const SizedBox(height: 10),
                                    NotificationBodyParagraph(
                                      body: body,
                                      read: read,
                                      scheme: scheme,
                                      textTheme: textTheme,
                                      accent: visual.accent,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (notification.createdAt != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            '${DateFormat.yMMMd(locale).format(notification.createdAt!)} · '
                            '${DateFormat.jm(locale).format(notification.createdAt!)}',
                            style: textTheme.labelMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Rich body line for plain vs donation notification payloads.
class NotificationBodyParagraph extends StatelessWidget {
  const NotificationBodyParagraph({
    super.key,
    required this.body,
    required this.read,
    required this.scheme,
    required this.textTheme,
    required this.accent,
  });

  final NotificationBodyContent body;
  final bool read;
  final ColorScheme scheme;
  final TextTheme textTheme;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final muted = scheme.onSurface.withValues(alpha: read ? 0.86 : 0.92);

    return switch (body) {
      NotificationBodyPlain(:final text) => Text(
        text,
        style: textTheme.bodyLarge?.copyWith(
          height: 1.4,
          fontWeight: read ? FontWeight.w400 : FontWeight.w600,
          color: scheme.onSurface,
        ),
      ),
      NotificationBodyDonation(:final prefix, :final code, :final suffix) =>
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: prefix,
                style: textTheme.bodyMedium?.copyWith(
                  height: 1.45,
                  fontWeight: read ? FontWeight.w400 : FontWeight.w500,
                  color: muted,
                ),
              ),
              TextSpan(
                text: code,
                style: textTheme.bodyLarge?.copyWith(
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.w800,
                  height: 1.45,
                  letterSpacing: 0.35,
                  color: accent,
                ),
              ),
              TextSpan(
                text: suffix,
                style: textTheme.bodyLarge?.copyWith(
                  height: 1.45,
                  fontWeight: read ? FontWeight.w500 : FontWeight.w600,
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
        ),
    };
  }
}

String notificationMessageTitle(
  AppLocalizations l10n,
  NotificationMessageType? t,
) {
  return switch (t) {
    null => l10n.notificationFallback,
    NotificationMessageType.number1 => l10n.notificationMsg1,
    NotificationMessageType.number2 => l10n.notificationMsg2,
    NotificationMessageType.number3 => l10n.notificationMsg3,
    NotificationMessageType.number4 => l10n.notificationMsg4,
    NotificationMessageType.number10 => l10n.notificationMsg10,
    NotificationMessageType.number11 => l10n.notificationMsg11,
    NotificationMessageType.number12 => l10n.notificationMsg12,
    NotificationMessageType.number20 => l10n.notificationMsg20,
    NotificationMessageType.number21 => l10n.notificationMsg21,
    NotificationMessageType.number22 => l10n.notificationMsg22,
    NotificationMessageType.number23 => l10n.notificationMsg23,
    NotificationMessageType.number30 => l10n.notificationMsg30,
  };
}

({IconData icon, Color accent}) notificationMessageVisual(
  ColorScheme scheme,
  NotificationMessageType? t,
) {
  return switch (t) {
    null => (icon: Icons.notifications_outlined, accent: scheme.primary),
    NotificationMessageType.number1 ||
    NotificationMessageType.number2 ||
    NotificationMessageType.number3 ||
    NotificationMessageType.number4 => (
      icon: Icons.mark_email_read_outlined,
      accent: scheme.tertiary,
    ),
    NotificationMessageType.number10 => (
      icon: Icons.volunteer_activism_outlined,
      accent: scheme.primary,
    ),
    NotificationMessageType.number11 => (
      icon: Icons.volunteer_activism_outlined,
      accent: const Color(0xFF66BB6A),
    ),
    NotificationMessageType.number12 => (
      icon: Icons.volunteer_activism_outlined,
      accent: const Color(0xFFEF5350),
    ),
    NotificationMessageType.number20 ||
    NotificationMessageType.number21 ||
    NotificationMessageType.number22 ||
    NotificationMessageType.number23 => (
      icon: Icons.campaign_outlined,
      accent: scheme.secondary,
    ),
    NotificationMessageType.number30 => (
      icon: Icons.local_shipping_outlined,
      accent: scheme.primary,
    ),
  };
}
