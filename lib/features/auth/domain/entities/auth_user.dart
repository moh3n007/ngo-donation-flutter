import 'dart:convert';

import '../../../../core/domain/entity.dart';

/// Authenticated donor user from auth API responses (not a DTO).
final class AuthUser extends Entity {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
  });

  final int? id;
  final String fullName;
  final String email;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'fullName': fullName,
    'email': email,
  };

  String toJsonString() => jsonEncode(toJson());

  static AuthUser? tryParseJsonString(String? raw) {
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return AuthUser.fromJson(map);
    } on Object {
      return null;
    }
  }

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] as int?,
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }
}
