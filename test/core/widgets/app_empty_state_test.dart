import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/app/theme/app_theme.dart';
import 'package:ngo_donation_app/core/widgets/app_empty_state.dart';

void main() {
  testWidgets('AppEmptyState shows title and message', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: AppEmptyState(
            title: 'Nothing here',
            message: 'Try again later.',
          ),
        ),
      ),
    );

    expect(find.text('Nothing here'), findsOneWidget);
    expect(find.text('Try again later.'), findsOneWidget);
  });
}
