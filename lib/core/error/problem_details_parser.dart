import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

/// JSON object from [Response.data], including when Dio decoded a JSON string body.
Map<String, dynamic>? responseDataAsJsonMap(Response<dynamic>? response) {
  return _asJsonMap(response?.data);
}

Map<String, dynamic>? _asJsonMap(dynamic data) {
  if (data is Map<String, dynamic>) {
    return data;
  }
  if (data is String) {
    try {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } on Object {
      return null;
    }
  }
  return null;
}

/// User-visible text from common API error JSON (not only RFC 7807).
///
/// Handles `{ "message": "..." }`, `{ "error": "..." }`, and `title` / `detail`.
String? tryParseApiErrorUserMessage(Response<dynamic>? response) {
  final map = responseDataAsJsonMap(response);
  if (map == null) {
    return null;
  }

  final message = map['message'];
  if (message is String) {
    final t = message.trim();
    if (t.isNotEmpty) {
      return t;
    }
  }

  final error = map['error'];
  if (error is String) {
    final t = error.trim();
    if (t.isNotEmpty) {
      return t;
    }
  }

  final title = map['title'];
  final detail = map['detail'];
  if (title is String && title.isNotEmpty) {
    if (detail is String && detail.isNotEmpty) {
      return '$title: $detail';
    }
    return title;
  }
  if (detail is String && detail.isNotEmpty) {
    return detail;
  }

  return null;
}

/// Parses [ProblemDetails] from an error response body when present (RFC 7807-style).
ProblemDetails? tryParseProblemDetails(Response<dynamic>? response) {
  if (response == null) {
    return null;
  }
  final map = _asJsonMap(response.data);
  if (map == null) {
    return null;
  }
  try {
    return ProblemDetails.fromJson(map);
  } on Object {
    return null;
  }
}
