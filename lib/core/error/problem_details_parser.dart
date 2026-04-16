import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

/// Parses [ProblemDetails] from an error response body when present (RFC 7807-style).
ProblemDetails? tryParseProblemDetails(Response<dynamic>? response) {
  if (response == null) {
    return null;
  }
  final data = response.data;
  Map<String, dynamic>? map;
  if (data is Map<String, dynamic>) {
    map = data;
  } else if (data is String) {
    try {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        map = decoded;
      }
    } on Object {
      return null;
    }
  }
  if (map == null) {
    return null;
  }
  try {
    return ProblemDetails.fromJson(map);
  } on Object {
    return null;
  }
}
