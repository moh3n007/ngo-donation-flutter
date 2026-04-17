import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';
import 'package:ngo_donation_app/features/notifications/domain/notification_tap_action.dart';
import 'package:ngo_donation_app/features/notifications/presentation/mappers/notification_tap_mapper.dart';

void main() {
  group('mapNotificationTapAction', () {
    test('donation message types with donationId open donation', () {
      final dto = NotificationDto(
        id: 1,
        messageType: NotificationMessageType.number11,
        data: '{"donationId":42,"trackingCode":"DON-X"}',
      );
      final action = mapNotificationTapAction(dto);
      expect(action, isA<NotificationTapOpenDonation>());
      expect((action as NotificationTapOpenDonation).donationId, 42);
    });

    test('donation message types with id fallback open donation', () {
      final dto = NotificationDto(
        id: 1,
        messageType: NotificationMessageType.number10,
        data: '{"id":99}',
      );
      final action = mapNotificationTapAction(dto);
      expect(action, isA<NotificationTapOpenDonation>());
      expect((action as NotificationTapOpenDonation).donationId, 99);
    });

    test('welcome message type (2) is read-only regardless of data', () {
      final dto = NotificationDto(
        id: 1,
        messageType: NotificationMessageType.number2,
        data: '{"secret":"do-not-show"}',
      );
      expect(mapNotificationTapAction(dto), isA<NotificationTapNone>());
    });

    test('non-donation message type yields none even with id in data', () {
      final dto = NotificationDto(
        id: 1,
        messageType: NotificationMessageType.number20,
        data: '{"donationId":42}',
      );
      expect(mapNotificationTapAction(dto), isA<NotificationTapNone>());
    });

    test('donation type without resolvable id yields none', () {
      final dto = NotificationDto(
        id: 1,
        messageType: NotificationMessageType.number12,
        data: '{"trackingCode":"DON-ONLY"}',
      );
      expect(mapNotificationTapAction(dto), isA<NotificationTapNone>());
    });
  });
}
