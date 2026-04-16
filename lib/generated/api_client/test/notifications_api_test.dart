import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for NotificationsApi
void main() {
  final instance = NgoDonationApi().getNotificationsApi();

  group(NotificationsApi, () {
    //Future<NotificationDtoPagedResultDto> apiNotificationsGet({ int page, int pageSize }) async
    test('test apiNotificationsGet', () async {
      // TODO
    });

    //Future<NotificationDto> apiNotificationsIdGet(int id) async
    test('test apiNotificationsIdGet', () async {
      // TODO
    });

    //Future apiNotificationsIdReadPatch(int id) async
    test('test apiNotificationsIdReadPatch', () async {
      // TODO
    });

  });
}
