import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/network/client/ngo_api_client.dart';

void main() {
  test('NgoApiClient exposes API groups backed by the same Dio', () {
    final dio = Dio();
    final client = NgoApiClient(dio);
    expect(client.auth, isNotNull);
    expect(client.health, isNotNull);
  });
}
