import 'dart:convert';

import 'package:ngo_donation_api/ngo_donation_api.dart';

/// JSON object from [NotificationDto.data], or null if not a JSON object.
Map<String, dynamic>? tryNotificationDataJsonMap(String? raw) {
  final trimmed = raw?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return null;
  }
  try {
    final decoded = jsonDecode(trimmed);
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
  } on Object {
    // Not JSON.
  }
  return null;
}

int? coerceNotificationInt(Object? v) {
  if (v == null) {
    return null;
  }
  if (v is int) {
    return v;
  }
  if (v is num) {
    return v.toInt();
  }
  if (v is String) {
    return int.tryParse(v.trim());
  }
  return null;
}

/// Resolves a donation primary key from `data` for donation-related message types.
///
/// Contract aligns with `docs/enum-mapping.md` (types 10–12). Prefer `donationId`,
/// then `id` inside the JSON object.
int? parseDonationIdFromNotificationPayload(
  NotificationMessageType? messageType,
  String? rawData,
) {
  if (messageType != NotificationMessageType.number10 &&
      messageType != NotificationMessageType.number11 &&
      messageType != NotificationMessageType.number12) {
    return null;
  }
  final map = tryNotificationDataJsonMap(rawData);
  if (map == null) {
    return null;
  }
  final fromDonationId = coerceNotificationInt(map['donationId']);
  if (fromDonationId != null) {
    return fromDonationId;
  }
  return coerceNotificationInt(map['id']);
}
