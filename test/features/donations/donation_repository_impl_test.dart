import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/domain.dart';
import 'package:ngo_donation_app/core/network/client/ngo_api_client.dart';
import 'package:ngo_donation_app/features/donations/data/datasources/donation_remote_datasource.dart';
import 'package:ngo_donation_app/features/donations/data/mappers/donation_mapper.dart';
import 'package:ngo_donation_app/features/donations/data/repositories/donation_repository_impl.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_enums.dart';
import 'package:ngo_donation_app/features/donations/domain/entities/donation_line_input.dart';

import '../../support/stub_dio.dart';

void main() {
  final mapper = DonationMapper();

  DonationRepositoryImpl repoWithRules(List<StubHttpRule> rules) {
    final dio = createStubDio(rules: rules);
    final remote = DonationRemoteDataSource(NgoApiClient(dio), dio);
    return DonationRepositoryImpl(remote: remote, mapper: mapper);
  }

  test('getDonations maps paged JSON', () async {
    final repo = repoWithRules([
      StubHttpRule(
        method: 'GET',
        pathEquals: '/api/Donation',
        responseData: <String, dynamic>{
          'items': [
            <String, dynamic>{
              'id': 10,
              'type': 1,
              'status': 1,
              'amount': 25,
              'currency': 'TL',
              'trackingCode': 'T-1',
            },
          ],
          'totalCount': 1,
          'page': 1,
          'pageSize': 20,
          'totalPages': 1,
        },
      ),
    ]);
    final r = await repo.getDonations(page: 1, pageSize: 20);
    expect(r.isSuccess, isTrue);
    final page = r.valueOrNull!;
    expect(page.items, hasLength(1));
    expect(page.items.first.id, 10);
    expect(page.items.first.type, DonationTypeKind.cash);
  });

  test('createDonation cash returns ok when amount provided', () async {
    final repo = repoWithRules([
      StubHttpRule(
        method: 'POST',
        pathEquals: '/api/Donation',
        responseData: <String, dynamic>{
          'id': 1,
          'donorId': 1,
          'type': 1,
          'amount': 50,
          'currency': 1,
          'status': 1,
        },
      ),
    ]);
    final r = await repo.createDonation(
      kind: DonationTypeKind.cash,
      cashAmount: 50,
    );
    expect(r.isSuccess, isTrue);
  });

  test('createDonation cash fails when amount missing', () async {
    final repo = repoWithRules([]);
    final r = await repo.createDonation(
      kind: DonationTypeKind.cash,
      cashAmount: null,
    );
    expect(r.isFailure, isTrue);
    expect(r.failureOrNull?.message, contains('Cash amount'));
  });

  test('createDonation in-kind fails when lines empty', () async {
    final repo = repoWithRules([]);
    final r = await repo.createDonation(
      kind: DonationTypeKind.inKind,
      lines: const [],
    );
    expect(r.isFailure, isTrue);
    expect(r.failureOrNull?.message, contains('In-kind'));
  });

  test('createDonation in-kind succeeds with lines', () async {
    final repo = repoWithRules([
      StubHttpRule(
        method: 'POST',
        pathEquals: '/api/Donation',
        responseData: <String, dynamic>{
          'id': 2,
          'donorId': 1,
          'type': 2,
          'status': 1,
        },
      ),
    ]);
    final r = await repo.createDonation(
      kind: DonationTypeKind.inKind,
      lines: const [
        DonationLineInput(inventoryId: 3, quantity: 2),
      ],
    );
    expect(r.isSuccess, isTrue);
  });

  test('deleteDonation completes on 204', () async {
    final repo = repoWithRules([
      StubHttpRule.deletePrefix(pathPrefix: '/api/Donation/'),
    ]);
    final r = await repo.deleteDonation(7);
    expect(r.isSuccess, isTrue);
  });

  test('getDonations propagates failure when request is not stubbed', () async {
    final repo = repoWithRules([]);
    final r = await repo.getDonations(page: 1, pageSize: 10);
    expect(r.isFailure, isTrue);
  });
}
