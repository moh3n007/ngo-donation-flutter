import 'dart:convert';

import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../app/localization/l10n/app_localizations.dart';

/// Result of formatting [NotificationDto.data] for display.
sealed class NotificationBodyContent {
  const NotificationBodyContent();
}

/// Raw payload string (no semantic formatting).
final class NotificationBodyPlain extends NotificationBodyContent {
  const NotificationBodyPlain(this.text);
  final String text;
}

/// Donation verified / rejected: prefix and suffix from l10n, [code] styled in UI.
final class NotificationBodyDonation extends NotificationBodyContent {
  const NotificationBodyDonation({
    required this.prefix,
    required this.code,
    required this.suffix,
  });
  final String prefix;
  final String code;
  final String suffix;
}

/// Formats [NotificationDto.data] for display.
///
/// Each [NotificationMessageType] may carry a different payload shape. Add a
/// branch in [formatNotificationDataBody] and a private formatter as product
/// documents the contract (see `docs/enum-mapping.md`).
NotificationBodyContent formatNotificationDataBody(
  AppLocalizations l10n,
  NotificationMessageType? messageType,
  String? rawData,
) {
  final trimmed = rawData?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return const NotificationBodyPlain('');
  }

  return switch (messageType) {
    NotificationMessageType.number11 ||
    NotificationMessageType.number12 =>
        _formatDonationOutcome(l10n, messageType!, trimmed),
    // Extend with further semantic formatters as product documents each type.
    _ => NotificationBodyPlain(trimmed),
  };
}

/// DonationVerified (11) / DonationRejected (12): prefer tracking code
/// (`DON-…`), then numeric id as `#id`, then regex on raw JSON string.
NotificationBodyDonation _formatDonationOutcome(
  AppLocalizations l10n,
  NotificationMessageType messageType,
  String raw,
) {
  final verified = messageType == NotificationMessageType.number11;
  final map = _tryJsonMap(raw);
  var code = _resolveDonationCode(map, raw);
  if (code.isEmpty) {
    code = '—';
  }
  if (verified) {
    return NotificationBodyDonation(
      prefix: l10n.notificationDataDonationVerifiedBodyBefore,
      code: code,
      suffix: l10n.notificationDataDonationVerifiedBodyAfter,
    );
  }
  return NotificationBodyDonation(
    prefix: l10n.notificationDataDonationRejectedBodyBefore,
    code: code,
    suffix: l10n.notificationDataDonationRejectedBodyAfter,
  );
}

String _resolveDonationCode(Map<String, dynamic>? map, String raw) {
  if (map != null) {
    final tc =
        map['trackingCode'] ?? map['tracking'] ?? map['tracking_code'];
    if (tc != null && tc.toString().trim().isNotEmpty) {
      return tc.toString().trim();
    }
    final id = _coerceToInt(map['donationId'] ?? map['id']);
    if (id != null) {
      return '#$id';
    }
  }

  final donMatch = RegExp(
    r'DON-[A-Za-z0-9\-]+',
  ).firstMatch(raw);
  if (donMatch != null) {
    return donMatch.group(0)!;
  }

  return '';
}

Map<String, dynamic>? _tryJsonMap(String raw) {
  try {
    final decoded = jsonDecode(raw);
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
  } on Object {
    // Not JSON.
  }
  return null;
}

int? _coerceToInt(Object? v) {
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
