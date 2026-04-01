import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/app/app.dart';
import 'package:love_insight_scanner/app/router/app_router.dart';
import 'package:love_insight_scanner/features/history/domain/saved_scan.dart';
import 'package:love_insight_scanner/features/history/presentation/recent_history_provider.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_section.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ProviderContainer> pumpApp(
    WidgetTester tester, {
    required Map<String, Object> storedValues,
    List<Override> overrides = const [],
    bool settle = true,
  }) async {
    SharedPreferences.setMockInitialValues(storedValues);
    final sharedPreferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ...overrides,
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const LoveInsightScannerApp(),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
    }
    return container;
  }

  testWidgets('onboarding intro renders cleanly on first launch', (
    tester,
  ) async {
    await pumpApp(tester, storedValues: {});

    expect(find.text('Relationship clarity, without the noise.'), findsWidgets);
    expect(find.text('Personalized connection scans'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Scan a new connection'), findsNothing);
  });

  testWidgets('disclaimer requires explicit acceptance before continuing', (
    tester,
  ) async {
    await pumpApp(tester, storedValues: {});

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    final acceptButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Accept and continue'),
    );
    expect(acceptButton.onPressed, isNull);

    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();

    final enabledAcceptButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Accept and continue'),
    );
    expect(enabledAcceptButton.onPressed, isNotNull);
  });

  testWidgets('language choice requires a selection and completes onboarding', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
      },
    );

    expect(find.text('Choose your language'), findsWidgets);

    var finishButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Finish setup'),
    );
    expect(finishButton.onPressed, isNull);

    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();

    finishButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Finish setup'),
    );
    expect(finishButton.onPressed, isNotNull);

    await tester.tap(find.text('Finish setup'));
    await tester.pumpAndSettle();

    expect(find.text('Neue Verbindung scannen'), findsOneWidget);
  });

  testWidgets('route guards block incomplete access to settings and home', (
    tester,
  ) async {
    final container = await pumpApp(tester, storedValues: {});
    final router = container.read(appRouterProvider);

    router.go(AppRoute.settings.path);
    await tester.pumpAndSettle();
    expect(find.text('Relationship clarity, without the noise.'), findsWidgets);

    router.go(AppRoute.disclaimer.path);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Accept and continue'));
    await tester.tap(find.text('Accept and continue'));
    await tester.pumpAndSettle();

    router.go(AppRoute.home.path);
    await tester.pumpAndSettle();
    expect(find.text('Choose your language'), findsWidgets);
  });

  testWidgets('completed onboarding is stable on restart', (tester) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
        'settings.locale.language_code': 'de',
      },
    );

    expect(find.text('Neue Verbindung scannen'), findsOneWidget);
    expect(
      find.text('Beziehungsklarheit ohne unnoetigen Ballast.'),
      findsNothing,
    );
  });

  testWidgets('home renders empty recent history state and scan CTA', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
      },
    );

    expect(find.text('Create a new relationship insight'), findsOneWidget);
    expect(find.text('Scan a new connection'), findsOneWidget);
    expect(find.text('No saved connections yet'), findsOneWidget);
  });

  testWidgets('home recent history preview reflects latest saved item', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
        'history.saved_scans': jsonEncode([
          _savedScan(title: 'Anna', other: 'Ben').toJson(),
        ]),
      },
    );

    expect(find.text('Anna x Ben'), findsOneWidget);
    expect(find.text('Unlocked report'), findsOneWidget);
    expect(find.text('Core dynamic body'), findsOneWidget);
  });

  testWidgets('home settings action opens settings screen', (tester) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
      },
    );

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsWidgets);
  });

  testWidgets('home CTA navigates to scan form', (tester) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
      },
    );

    await tester.ensureVisible(find.text('Scan a new connection'));
    await tester.tap(find.text('Scan a new connection'));
    await tester.pumpAndSettle();

    expect(find.text('New scan'), findsWidgets);
    expect(find.text('Your name'), findsOneWidget);
    expect(find.text('Other person'), findsOneWidget);
  });

  testWidgets('home renders loading state from recent history provider', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
      },
      overrides: [
        recentHistoryProvider.overrideWith(
          (ref) => Completer<List<RecentHistoryPreviewItem>>().future,
        ),
      ],
      settle: false,
    );

    expect(find.text('Loading your recent insights...'), findsOneWidget);
  });

  testWidgets('home renders error state from recent history provider', (
    tester,
  ) async {
    await pumpApp(
      tester,
      storedValues: {
        'settings.disclaimer.accepted': true,
        'settings.disclaimer.version': 'v1',
        'settings.onboarding.completed': true,
      },
      overrides: [
        recentHistoryProvider.overrideWith((ref) async {
          throw Exception('stub error');
        }),
      ],
    );

    expect(find.text('Recent insights are unavailable'), findsOneWidget);
  });

  testWidgets('scan route is still guarded before onboarding is complete', (
    tester,
  ) async {
    final container = await pumpApp(tester, storedValues: {});
    final router = container.read(appRouterProvider);

    router.go(AppRoute.scan.path);
    await tester.pumpAndSettle();

    expect(find.text('Relationship clarity, without the noise.'), findsWidgets);
    expect(find.text('New scan'), findsNothing);
  });
}

SavedScan _savedScan({required String title, required String other}) {
  return SavedScan(
    id: 'saved-1',
    timestampIso8601: '2026-03-01T00:00:00.000Z',
    localeCode: 'en',
    input: ScanInput(personAName: title, personBName: other),
    signalProfile: const SignalProfile(
      seed: 1,
      generatorVersion: 'mvp_v1',
      attraction: 80,
      emotionalAlignment: 65,
      tension: 70,
      trustFriction: 55,
      futurePull: 74,
      imbalance: 40,
    ),
    teaser: const InsightTeaser(
      generatorVersion: 'mvp_v1',
      headline: 'Teaser headline',
      tensionLine: 'Tension',
      potentialLine: 'Potential',
      lockedHook: 'Hook',
    ),
    premiumUnlocked: true,
    premiumReport: const PremiumInsightReport(
      generatorVersion: 'mvp_v1',
      coreDynamic: PremiumInsightSection(
        title: 'Core dynamic',
        body: 'Core dynamic body',
      ),
      attractionGlue: PremiumInsightSection(title: 'Attraction', body: 'Body'),
      friction: PremiumInsightSection(title: 'Friction', body: 'Body'),
      hiddenImbalance: PremiumInsightSection(title: 'Imbalance', body: 'Body'),
      timingOutlook: PremiumInsightSection(title: 'Timing', body: 'Body'),
      guidance: PremiumInsightSection(title: 'Guidance', body: 'Body'),
      redGreenSummary: PremiumInsightSection(title: 'Summary', body: 'Body'),
    ),
    generatorVersion: 'mvp_v1',
  );
}
