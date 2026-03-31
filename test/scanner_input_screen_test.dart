import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/app/app.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> pumpScannerApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'settings.disclaimer.accepted': true,
      'settings.disclaimer.version': 'v1',
      'settings.onboarding.completed': true,
    });
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const LoveInsightScannerApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Scan a new connection'));
    await tester.tap(find.text('Scan a new connection'));
    await tester.pumpAndSettle();
  }

  testWidgets('scan form shows localized required validation errors', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    await tester.ensureVisible(find.text('Generate insight'));
    await tester.tap(find.text('Generate insight'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name.'), findsNWidgets(2));
  });

  testWidgets('scan form clears validation after valid name input', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    await tester.ensureVisible(find.text('Generate insight'));
    await tester.tap(find.text('Generate insight'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), '  Ana  ');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name.'), findsNothing);
  });

  testWidgets('relationship type and concern selectors update cleanly', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    await tester.ensureVisible(find.text('Relationship status'));
    await tester.tap(find.byIcon(Icons.arrow_drop_down).at(0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Situationship').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('What is on your mind right now?'));
    await tester.tap(find.byIcon(Icons.arrow_drop_down).at(1));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mixed signals').last);
    await tester.pumpAndSettle();

    expect(find.text('Situationship'), findsOneWidget);
    expect(find.text('Mixed signals'), findsOneWidget);
  });

  testWidgets('optional birthday controls render without blocking the form', (
    tester,
  ) async {
    await pumpScannerApp(tester);

    expect(find.text('Your birthday (optional)'), findsWidgets);
    expect(find.text("Other person's birthday (optional)"), findsWidgets);

    await tester.enterText(find.byType(TextField).at(0), 'Ana');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('Generate insight'));
    await tester.tap(find.text('Generate insight'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name.'), findsNothing);
  });
}
