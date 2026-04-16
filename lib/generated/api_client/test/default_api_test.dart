import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for DefaultApi
void main() {
  final instance = NgoDonationApi().getDefaultApi();

  group(DefaultApi, () {
    // Health check
    //
    //Future<HealthGet200Response> healthGet() async
    test('test healthGet', () async {
      // TODO
    });

  });
}
