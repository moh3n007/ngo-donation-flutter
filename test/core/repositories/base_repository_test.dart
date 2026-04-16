import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/domain.dart';
import 'package:ngo_donation_app/core/error/failure.dart';
import 'package:ngo_donation_app/core/repositories/base_repository.dart';

final class _TestRepo extends BaseRepository {
  Future<AppResult<int>> success() => guard(() async => 1);

  Future<AppResult<int>> failure() => guard(() async {
    throw const ClientFailure(message: 'bad');
  });
}

void main() {
  test('guard returns ok when inner future completes', () async {
    final r = await _TestRepo().success();
    expect(r.isSuccess, isTrue);
    expect(r.valueOrNull, 1);
  });

  test('guard maps Failure to err', () async {
    final r = await _TestRepo().failure();
    expect(r.isFailure, isTrue);
    expect(r.failureOrNull, isA<ClientFailure>());
  });
}
