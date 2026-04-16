import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/domain/result.dart';
import 'package:ngo_donation_app/core/error/failure.dart';

void main() {
  test('AppResult.ok exposes value', () {
    const r = AppResult<int>.ok(7);
    expect(r.isSuccess, isTrue);
    expect(r.isFailure, isFalse);
    expect(r.valueOrNull, 7);
    expect(r.failureOrNull, isNull);
  });

  test('AppResult.err exposes failure', () {
    const f = ClientFailure(message: 'x');
    final r = AppResult<int>.err(f);
    expect(r.isSuccess, isFalse);
    expect(r.isFailure, isTrue);
    expect(r.valueOrNull, isNull);
    expect(r.failureOrNull, f);
  });
}
