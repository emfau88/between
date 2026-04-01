import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/app/app.dart';
import 'package:love_insight_scanner/core/analytics/analytics_events.dart';
import 'package:love_insight_scanner/core/analytics/analytics_service.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<TestAnalyticsService> pumpScannerApp(
    WidgetTester tester, {
    String localeCode = 'en',
    TestAnalyticsService? analyticsService,
  }) async {
    final testAnalyticsService = analyticsService ?? TestAnalyticsService();

    SharedPreferences.setMockInitialValues({
      'settings.disclaimer.accepted': true,
      'settings.disclaimer.version': 'v1',
      'settings.onboarding.completed': true,
      'settings.locale.language_code': localeCode,
    });
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          analyticsServiceProvider.overrideWithValue(testAnalyticsService),
        ],
        child: const LoveInsightScannerApp(),
      ),
    );
    await tester.pumpAndSettle();

    final homeCta = localeCode == 'de'
        ? 'Neue Verbindung scannen'
        : 'Scan a new connection';

    await tester.ensureVisible(find.text(homeCta));
    await tester.tap(find.text(homeCta));
    await tester.pumpAndSettle();

    return testAnalyticsService;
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

  testWidgets('submit opens dedicated teaser result screen', (tester) async {
    await pumpScannerApp(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('Generate insight'));
    await tester.tap(find.text('Generate insight'));
    await tester.pumpAndSettle();

    expect(find.text('Your teaser'), findsOneWidget);
    expect(find.text('What feels tense'), findsOneWidget);
    expect(find.text('What still has pull'), findsOneWidget);
    expect(find.text('What unlocks next'), findsOneWidget);
    expect(find.text('Generate insight'), findsNothing);
  });

  testWidgets('unlock cta reaches paywall route and tracks analytics', (
    tester,
  ) async {
    final analytics = await pumpScannerApp(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('Generate insight'));
    await tester.tap(find.text('Generate insight'));
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserViewed));

    await tester.ensureVisible(find.text('Unlock full insight'));
    await tester.tap(find.text('Unlock full insight'));
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserUnlockTapped));
    expect(find.text('Unlock insight'), findsOneWidget);
    expect(
      find.text(
        'This shell keeps the paywall entry clean while billing stays out of scope for this block.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('german teaser result basics render cleanly', (tester) async {
    await pumpScannerApp(tester, localeCode: 'de');

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), 'Ben');
    await tester.ensureVisible(find.text('Insight erstellen'));
    await tester.tap(find.text('Insight erstellen'));
    await tester.pumpAndSettle();

    expect(find.text('Dein Teaser'), findsOneWidget);
    expect(find.text('Was angespannt wirkt'), findsOneWidget);
    expect(find.text('Vollstaendigen Insight freischalten'), findsOneWidget);
  });
}

class TestAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> events = <AnalyticsEvent>[];

  @override
  Future<void> track(AnalyticsEvent event) async {
    events.add(event);
  }
}
