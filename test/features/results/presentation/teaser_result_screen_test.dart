import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:love_insight_scanner/app/l10n/generated/app_localizations.dart';
import 'package:love_insight_scanner/app/router/app_router.dart';
import 'package:love_insight_scanner/core/analytics/analytics_events.dart';
import 'package:love_insight_scanner/core/analytics/analytics_service.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_item.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/presentation/current_scan_draft_provider.dart';
import 'package:love_insight_scanner/features/results/presentation/pending_analysis_intro_provider.dart';
import 'package:love_insight_scanner/features/results/presentation/teaser_result_screen.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';

void main() {
  testWidgets('teaser result renders any number of locked items from domain data', (
    tester,
  ) async {
    await _pumpTeaserResultScreen(
      tester,
      draft: _draftWithLockedItems([
        _item('one', 'First locked read', 'Preview one'),
        _item('two', 'Second locked read', 'Preview two'),
        _item('three', 'Third locked read', 'Preview three'),
        _item('four', 'Fourth locked read', 'Preview four'),
      ]),
    );

    expect(find.text('First locked read'), findsWidgets);
    expect(find.text('Second locked read'), findsWidgets);
    expect(find.text('Third locked read'), findsWidgets);
    expect(find.text('Fourth locked read'), findsWidgets);
  });

  testWidgets('teaser result does not crash when locked items are empty', (
    tester,
  ) async {
    await _pumpTeaserResultScreen(
      tester,
      draft: _draftWithLockedItems(const []),
    );

    expect(find.text('Locked hook'), findsOneWidget);
    expect(find.byIcon(Icons.lock), findsNothing);
  });

  testWidgets('tapping a locked item opens item-specific preview bottom sheet', (
    tester,
  ) async {
    await _pumpTeaserResultScreen(
      tester,
      draft: _draftWithLockedItems([
        _item('one', 'First locked read', 'Preview one'),
        _item('two', 'Second locked read', 'Preview two'),
      ]),
    );

    await tester.ensureVisible(find.text('Second locked read').last);
    await tester.tap(find.text('Second locked read').last);
    await tester.pumpAndSettle();

    expect(find.text('Second locked read'), findsWidgets);
    expect(find.text('Preview two'), findsOneWidget);
    expect(find.text('Preview one'), findsNothing);
  });

  testWidgets('bottom sheet CTA reaches existing paywall route', (tester) async {
    final analytics = TestAnalyticsService();

    await _pumpTeaserResultScreen(
      tester,
      analyticsService: analytics,
      draft: _draftWithLockedItems([
        _item('one', 'First locked read', 'Preview one'),
      ]),
    );

    await tester.ensureVisible(find.text('First locked read').last);
    await tester.tap(find.text('First locked read').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.widgetWithText(FilledButton, 'Unlock my full reading').last,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Unlock my full reading').last);
    await tester.pumpAndSettle();

    expect(analytics.events, contains(AnalyticsEvent.teaserUnlockTapped));
    expect(find.text('Paywall destination'), findsOneWidget);
  });

  testWidgets('fresh scan shows analysis intro, then reveals the result', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        currentScanDraftProvider.overrideWith(
          () => TestCurrentScanDraftController(
            _draftWithLockedItems([_item('one', 'First locked read', 'P')]),
          ),
        ),
        analyticsServiceProvider.overrideWithValue(TestAnalyticsService()),
      ],
    );
    addTearDown(container.dispose);
    container.read(pendingAnalysisIntroProvider.notifier).state = true;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: const TeaserResultScreen(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Reading the signals…'), findsOneWidget);
    expect(find.byType(CustomScrollView), findsNothing);

    await tester.pumpAndSettle();

    expect(find.byType(CustomScrollView), findsOneWidget);
    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, -2000),
      3000,
    );
    await tester.pumpAndSettle();
    expect(find.text('Tension line'), findsOneWidget);
    expect(container.read(pendingAnalysisIntroProvider), isFalse);
  });
}

Future<void> _pumpTeaserResultScreen(
  WidgetTester tester, {
  required CurrentScanDraft draft,
  Locale locale = const Locale('en'),
  TestAnalyticsService? analyticsService,
}) async {
  final router = GoRouter(
    initialLocation: AppRoute.results.path,
    routes: [
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (context, state) => const Scaffold(body: Text('Home destination')),
      ),
      GoRoute(
        path: AppRoute.results.path,
        name: AppRoute.results.name,
        builder: (context, state) => const TeaserResultScreen(),
      ),
      GoRoute(
        path: AppRoute.paywall.path,
        name: AppRoute.paywall.name,
        builder: (context, state) => const Scaffold(body: Text('Paywall destination')),
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        currentScanDraftProvider.overrideWith(
          () => TestCurrentScanDraftController(draft),
        ),
        analyticsServiceProvider.overrideWithValue(
          analyticsService ?? TestAnalyticsService(),
        ),
      ],
      child: MaterialApp.router(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        routerConfig: router,
      ),
    ),
  );

  await tester.pumpAndSettle();
  await tester.fling(find.byType(CustomScrollView), const Offset(0, -2000), 3000);
  await tester.pumpAndSettle();
}

CurrentScanDraft _draftWithLockedItems(List<LockedTeaserItem> lockedItems) {
  return CurrentScanDraft(
    input: const ScanInput(personAName: 'Anna', personBName: 'Ben'),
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
    insightTeaser: InsightTeaser(
      generatorVersion: 'mvp_v1',
      headline: 'Headline',
      tensionLine: 'Tension line',
      potentialLine: 'Potential line',
      lockedHook: 'Locked hook',
      lockedItems: lockedItems,
    ),
    generatorVersion: 'mvp_v1',
  );
}

LockedTeaserItem _item(String id, String title, String previewText) {
  return LockedTeaserItem(
    id: id,
    title: title,
    previewText: previewText,
    premiumTargetKey: 'core_dynamic',
  );
}

class TestCurrentScanDraftController extends CurrentScanDraftController {
  TestCurrentScanDraftController(this._draft);

  final CurrentScanDraft _draft;

  @override
  CurrentScanDraft? build() => _draft;
}

class TestAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> events = <AnalyticsEvent>[];

  @override
  Future<void> track(AnalyticsEvent event) async {
    events.add(event);
  }
}
