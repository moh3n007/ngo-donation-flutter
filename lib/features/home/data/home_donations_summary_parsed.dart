/// Parsed `/api/Donor/me/donations-summary` JSON without strict OpenAPI enums.
///
/// The generated client expects `cash.currency` as a numeric enum (`1`), but the
/// backend may return ISO-like codes such as `"TL"` or `"TRY"`, which would
/// fail deserialization and leave the home impact card empty.
class HomeDonationsSummaryParsed {
  const HomeDonationsSummaryParsed({
    required this.cashAmount,
    required this.currencyDisplay,
    required this.inKindLines,
  });

  final double? cashAmount;

  /// Raw currency code from API (e.g. `TL`, `TRY`) for display.
  final String? currencyDisplay;

  final List<HomeInKindLineParsed> inKindLines;

  static HomeDonationsSummaryParsed? fromJson(Map<String, dynamic> json) {
    double? cashAmount;
    String? currencyDisplay;

    final cash = json['cash'];
    if (cash is Map) {
      final c = Map<String, dynamic>.from(cash);
      final ta = c['totalAmount'];
      if (ta is num) {
        cashAmount = ta.toDouble();
      }
      final cur = c['currency'];
      if (cur is String && cur.isNotEmpty) {
        currencyDisplay = cur;
      } else if (cur is int) {
        currencyDisplay = cur == 1 ? 'TRY' : '$cur';
      }
    }

    final items = json['inKindItems'];
    final lines = <HomeInKindLineParsed>[];
    if (items is List) {
      for (final raw in items) {
        if (raw is! Map) {
          continue;
        }
        final e = Map<String, dynamic>.from(raw);
        final name = e['itemName'] as String? ?? '—';
        final cat = e['category'] as String? ?? '';
        final q = e['totalQuantity'];
        final qi = q is num ? q.toInt() : int.tryParse('$q') ?? 0;
        lines.add(
          HomeInKindLineParsed(itemName: name, category: cat, quantity: qi),
        );
      }
    }

    final hasCash = cashAmount != null;
    final hasInKind = lines.isNotEmpty;
    if (!hasCash && !hasInKind) {
      return null;
    }

    return HomeDonationsSummaryParsed(
      cashAmount: cashAmount,
      currencyDisplay: currencyDisplay,
      inKindLines: lines,
    );
  }
}

class HomeInKindLineParsed {
  const HomeInKindLineParsed({
    required this.itemName,
    required this.category,
    required this.quantity,
  });

  final String itemName;
  final String category;
  final int quantity;
}
