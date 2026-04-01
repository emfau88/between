import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/history/data/history_local_storage.dart';
import 'package:love_insight_scanner/features/history/data/shared_preferences_history_repository.dart';
import 'package:love_insight_scanner/features/history/domain/saved_scan.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_item.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_section.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('history repository saves and reloads newest scan first', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final repository = SharedPreferencesHistoryRepository(
      storage: HistoryLocalStorage(preferences),
    );

    await repository.saveScan(
      _savedScan(id: 'old', timestamp: '2026-01-01T00:00:00.000Z'),
    );
    await repository.saveScan(
      _savedScan(id: 'new', timestamp: '2026-02-01T00:00:00.000Z'),
    );

    final scans = await repository.loadSavedScans();

    expect(scans, hasLength(2));
    expect(scans.first.id, 'new');
    expect(scans.first.premiumReport?.coreDynamic.title, 'Core dynamic');
  });
}

SavedScan _savedScan({required String id, required String timestamp}) {
  return SavedScan(
    id: id,
    timestampIso8601: timestamp,
    localeCode: 'en',
    input: const ScanInput(personAName: 'Anna', personBName: 'Ben'),
    signalProfile: const SignalProfile(
      seed: 1,
      generatorVersion: 'mvp_v1',
      attraction: 80,
      emotionalAlignment: 65,
      tension: 72,
      trustFriction: 60,
      futurePull: 75,
      imbalance: 42,
    ),
    teaser: const InsightTeaser(
      generatorVersion: 'mvp_v1',
      headline: 'Headline',
      tensionLine: 'Tension',
      potentialLine: 'Potential',
      lockedHook: 'Hook',
      lockedItems: [
        LockedTeaserItem(
          id: 'core_dynamic',
          title: 'What is really driving this',
          previewText: 'Preview',
          premiumTargetKey: 'core_dynamic',
        ),
      ],
    ),
    premiumUnlocked: true,
    premiumReport: const PremiumInsightReport(
      generatorVersion: 'mvp_v1',
      coreDynamic: PremiumInsightSection(title: 'Core dynamic', body: 'Body'),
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
