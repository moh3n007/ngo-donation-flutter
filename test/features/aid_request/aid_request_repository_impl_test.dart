import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/network/client/ngo_api_client.dart';
import 'package:ngo_donation_app/features/aid_request/data/datasources/aid_request_remote_datasource.dart';
import 'package:ngo_donation_app/features/aid_request/data/mappers/aid_request_mapper.dart';
import 'package:ngo_donation_app/features/aid_request/data/repositories/aid_request_repository_impl.dart';

import '../../support/stub_dio.dart';

void main() {
  test('getAidRequests maps items from stubbed OpenAPI JSON', () async {
    final dio = createStubDio(
      rules: [
        StubHttpRule(
          method: 'GET',
          pathEquals: '/api/AidRequest',
          responseData: <String, dynamic>{
            'items': [
              <String, dynamic>{
                'beneficiaryName': 'A',
                'itemName': 'Blankets',
                'category': 'Shelter',
              },
            ],
            'totalCount': 1,
            'page': 1,
            'pageSize': 20,
            'totalPages': 1,
          },
        ),
      ],
    );
    final remote = AidRequestRemoteDataSource(NgoApiClient(dio));
    final repo = AidRequestRepositoryImpl(
      remote: remote,
      mapper: AidRequestMapper(),
    );
    final r = await repo.getAidRequests(page: 1, pageSize: 20);
    expect(r.isSuccess, isTrue);
    final page = r.valueOrNull!;
    expect(page.items, hasLength(1));
    expect(page.items.first.itemName, 'Blankets');
  });

  test('getAidRequests returns failure when stub missing', () async {
    final dio = createStubDio(rules: const []);
    final remote = AidRequestRemoteDataSource(NgoApiClient(dio));
    final repo = AidRequestRepositoryImpl(
      remote: remote,
      mapper: AidRequestMapper(),
    );
    final r = await repo.getAidRequests(page: 1, pageSize: 20);
    expect(r.isFailure, isTrue);
  });
}
