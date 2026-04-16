import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ngo_donation_app/app/app.dart';

void main() {
  testWidgets('app builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: NgoDonationApp(),
      ),
    );
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
