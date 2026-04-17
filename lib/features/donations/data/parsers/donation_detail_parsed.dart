/// Tolerant parser for `GET /api/Donation/{id}` (same currency quirks as list).
class DonationDetailParsed {
  const DonationDetailParsed({
    required this.id,
    required this.typeValue,
    required this.statusValue,
    required this.amount,
    required this.currencyDisplay,
    required this.transactionDate,
    required this.trackingCode,
    required this.lines,
  });

  final int id;
  final int? typeValue;
  final int? statusValue;
  final double? amount;
  final String? currencyDisplay;
  final DateTime? transactionDate;
  final String? trackingCode;
  final List<DonationDetailLineParsed> lines;

  static DonationDetailParsed? fromJson(Map<String, dynamic> json) {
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

    final lines = <DonationDetailLineParsed>[];
    final itemsJson = json['items'];
    if (itemsJson is List) {
      for (final e in itemsJson) {
        if (e is! Map) {
          continue;
        }
        final m = Map<String, dynamic>.from(e);
        final inv = m['inventoryId'];
        final qty = m['quantity'];
        lines.add(
          DonationDetailLineParsed(
            inventoryId: inv is num ? inv.toInt() : int.tryParse('$inv'),
            quantity: qty is num ? qty.toInt() : int.tryParse('$qty'),
          ),
        );
      }
    }

    return DonationDetailParsed(
      id: id,
      typeValue: _disc(json['type']),
      statusValue: _disc(json['status']),
      amount: amount,
      currencyDisplay: _currency(json['currency']),
      transactionDate: transactionDate,
      trackingCode: json['trackingCode'] as String?,
      lines: lines,
    );
  }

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
}

class DonationDetailLineParsed {
  const DonationDetailLineParsed({required this.inventoryId, required this.quantity});

  final int? inventoryId;
  final int? quantity;
}
