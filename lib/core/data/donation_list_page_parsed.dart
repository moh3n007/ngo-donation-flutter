/// Tolerant parser for `GET /api/Donation` JSON.
///
/// The generated client expects `currency` as enum `1` only; the API may return
/// `"TL"` / `"TRY"`, which breaks [DonationListItemDto.fromJson] and leaves the
/// activity list empty when combined with silent error handling.
class DonationListPageParsed {
  const DonationListPageParsed({
    required this.items,
    required this.totalCount,
    this.page,
    this.pageSize,
    this.totalPages,
  });

  final List<DonationListRowParsed> items;
  final int totalCount;
  final int? page;
  final int? pageSize;
  final int? totalPages;

  static DonationListPageParsed fromJson(Map<String, dynamic> json) {
    final raw = json['items'];
    final rows = <DonationListRowParsed>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map) {
          final row = DonationListRowParsed.fromJson(
            Map<String, dynamic>.from(e),
          );
          if (row != null) {
            rows.add(row);
          }
        }
      }
    }

    final tc = json['totalCount'];
    final totalCount = tc is num
        ? tc.toInt()
        : int.tryParse('$tc') ?? rows.length;

    int? optInt(Object? key) {
      final v = json[key];
      if (v is num) {
        return v.toInt();
      }
      if (v != null) {
        return int.tryParse('$v');
      }
      return null;
    }

    return DonationListPageParsed(
      items: rows,
      totalCount: totalCount,
      page: optInt('page'),
      pageSize: optInt('pageSize'),
      totalPages: optInt('totalPages'),
    );
  }
}

class DonationListRowParsed {
  const DonationListRowParsed({
    required this.id,
    required this.typeValue,
    required this.statusValue,
    required this.amount,
    required this.currencyDisplay,
    required this.transactionDate,
    required this.trackingCode,
    required this.inKindLineCount,
  });

  final int id;
  final int? typeValue;
  final int? statusValue;
  final double? amount;

  /// Currency label from API (e.g. `TL`, `TRY`) when not using numeric enum.
  final String? currencyDisplay;
  final DateTime? transactionDate;
  final String? trackingCode;

  /// Length of `items` from API (inventory lines for in-kind donations).
  final int? inKindLineCount;

  static int? _disc(dynamic v) {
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
      return int.tryParse(v);
    }
    return null;
  }

  static String? _currency(dynamic v) {
    if (v == null) {
      return null;
    }
    if (v is String && v.isNotEmpty) {
      return v;
    }
    if (v is int) {
      return v == 1 ? 'TRY' : '$v';
    }
    if (v is num) {
      final i = v.toInt();
      return i == 1 ? 'TRY' : '$i';
    }
    return null;
  }

  static DonationListRowParsed? fromJson(Map<String, dynamic> json) {
    final idRaw = json['id'];
    final id = idRaw is num ? idRaw.toInt() : int.tryParse('$idRaw');
    if (id == null) {
      return null;
    }

    final amt = json['amount'];
    double? amount;
    if (amt is num) {
      amount = amt.toDouble();
    }

    DateTime? transactionDate;
    final td = json['transactionDate'];
    if (td is String) {
      transactionDate = DateTime.tryParse(td);
    }

    int? inKindLineCount;
    final itemsJson = json['items'];
    if (itemsJson is List) {
      inKindLineCount = itemsJson.length;
    }

    return DonationListRowParsed(
      id: id,
      typeValue: _disc(json['type']),
      statusValue: _disc(json['status']),
      amount: amount,
      currencyDisplay: _currency(json['currency']),
      transactionDate: transactionDate,
      trackingCode: json['trackingCode'] as String?,
      inKindLineCount: inKindLineCount,
    );
  }
}
