import 'package:test/test.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';


/// tests for HealthApi
void main() {
  final instance = NgoDonationApi().getHealthApi();

  group(HealthApi, () {
    //Future<HealthResponseDto> apiHealthGet() async
    test('test apiHealthGet', () async {
      // TODO
    });

  });
}
