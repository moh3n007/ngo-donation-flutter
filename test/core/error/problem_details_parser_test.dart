import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/error/problem_details_parser.dart';

void main() {
  test('tryParseProblemDetails reads JSON map', () {
    final r = Response<dynamic>(
      requestOptions: RequestOptions(path: '/'),
      data: <String, dynamic>{'title': 'T', 'status': 422},
    );
    final pd = tryParseProblemDetails(r);
    expect(pd?.title, 'T');
    expect(pd?.status, 422);
  });

  test('tryParseProblemDetails reads JSON string body', () {
    final r = Response<dynamic>(
      requestOptions: RequestOptions(path: '/'),
      data: jsonEncode(<String, dynamic>{'title': 'X', 'status': 400}),
    );
    final pd = tryParseProblemDetails(r);
    expect(pd?.title, 'X');
  });

  test('tryParseApiErrorUserMessage reads message key', () {
    final r = Response<dynamic>(
      requestOptions: RequestOptions(path: '/'),
      data: <String, dynamic>{'message': 'Invalid email or password.'},
    );
    expect(tryParseApiErrorUserMessage(r), 'Invalid email or password.');
  });
}
