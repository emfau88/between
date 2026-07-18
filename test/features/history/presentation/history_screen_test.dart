import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:love_insight_scanner/app/router/app_router.dart';
import 'package:love_insight_scanner/features/history/domain/scan_history_recorder.dart';
import 'package:love_insight_scanner/features/history/presentation/history_groups_provider.dart';
import 'package:love_insight_scanner/features/history/presentation/history_screen.dart';
import 'package:love_insight_scanner/features/results/domain/insight_generation_providers.dart';
import 'package:love_insight_scanner/features/results/presentation/current_scan_draft_provider.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/presentation/scan_prefill_provider.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _positiveCrush = ScanInput(
  personAName: 'Anna',
  personBName: 'Ben',
  relationshipType: RelationshipType.crush,
  contactFrequency: ContactFrequency.regular,
  personReaction: PersonReaction.noticeablyDifferent,
  signalClarity: SignalClarity.clearlyPositive,
);

const _negativeCrush = ScanInput(
  personAName: 'Anna',
  personBName: 'ben ',
  relationshipType: RelationshipType.crush,
  contactFrequency: ContactFrequency.none,
  personReaction: PersonReaction.noReaction,
  signalClarity: SignalClarity.nothing,
);

Future<SharedPreferences> _seededPrefs(List<ScanInput> inputs) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  final factory = container.read(currentScanDraftFactoryProvider);
  final recorder = container.read(scanHistoryRecorderProvider);
  for (final input in inputs) {
    await recorder.recordDraft(
      factory.create(input: input, locale: const Locale('en')),
      const Locale('en'),
    );
  }
  container.dispose();
  return prefs;
}

Future<ProviderContainer> _pumpHistory(
  WidgetTester tester,
  SharedPreferences prefs,
) async {
  final router = GoRouter(
    initialLocation: AppRoute.history.path,
    routes: [
      GoRoute(
        path: AppRoute.history.path,
        name: AppRoute.history.name,
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (context, state) => const Scaffold(body: Text('home-stub')),
      ),
      GoRoute(
        path: AppRoute.scan.path,
        name: AppRoute.scan.name,
        builder: (context, state) => const Scaffold(body: Text('scan-stub')),
      ),
      GoRoute(
        path: AppRoute.results.path,
        name: AppRoute.results.name,
        builder: (context, state) => const Scaffold(body: Text('results-stub')),
      ),
      GoRoute(
        path: AppRoute.premiumReport.path,
        name: AppRoute.premiumReport.name,
        builder: (context, state) => const Scaffold(body: Text('report-stub')),
      ),
    ],
  );

  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  test('groups are keyed case- and whitespace-insensitively', () async {
    final prefs = await _seededPrefs([_negativeCrush, _positiveCrush]);
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);

    final groups = await container.read(historyGroupsProvider.future);

    expect(groups, hasLength(1));
    expect(groups.single.scans, hasLength(2));
    expect(groups.single.previous, isNotNull);
  });

  testWidgets('renders person group with progression line', (tester) async {
    final prefs = await _seededPrefs([_negativeCrush, _positiveCrush]);
    await _pumpHistory(tester, prefs);

    expect(find.text('Ben'), findsOneWidget);
    expect(find.textContaining('Since last scan'), findsOneWidget);
    expect(find.text('Run a follow-up check'), findsOneWidget);
  });

  testWidgets('tapping a teaser entry rehydrates the draft and opens results', (
    tester,
  ) async {
    final prefs = await _seededPrefs([_positiveCrush]);
    final container = await _pumpHistory(tester, prefs);

    await tester.tap(find.text('Teaser').first);
    await tester.pumpAndSettle();

    expect(find.text('results-stub'), findsOneWidget);
    final draft = container.read(currentScanDraftProvider);
    expect(draft, isNotNull);
    expect(draft!.input.personBName, 'Ben');
    expect(draft.coreDynamic, isNotNull);
    expect(draft.savedScanId, isNotEmpty);
  });

  testWidgets('follow-up check prefills person and relationship type', (
    tester,
  ) async {
    final prefs = await _seededPrefs([_positiveCrush]);
    final container = await _pumpHistory(tester, prefs);

    await tester.tap(find.text('Run a follow-up check'));
    await tester.pumpAndSettle();

    expect(find.text('scan-stub'), findsOneWidget);
    final prefill = container.read(scanPrefillProvider);
    expect(prefill, isNotNull);
    expect(prefill!.personBName, 'Ben');
    expect(prefill.relationshipType, RelationshipType.crush);
  });
}
