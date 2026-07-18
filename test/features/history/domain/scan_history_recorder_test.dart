import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/history/data/shared_preferences_history_repository.dart';
import 'package:love_insight_scanner/features/history/domain/history_repository_provider.dart';
import 'package:love_insight_scanner/features/history/domain/saved_scan.dart';
import 'package:love_insight_scanner/features/history/domain/scan_history_recorder.dart';
import 'package:love_insight_scanner/features/results/domain/insight_generation_providers.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProviderContainer> createContainer() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    return container;
  }

  const input = ScanInput(
    personAName: 'Anna',
    personBName: 'Ben',
    relationshipType: RelationshipType.crush,
  );

  test('submit-style recording stores a locked scan', () async {
    final container = await createContainer();
    final draft = container
        .read(currentScanDraftFactoryProvider)
        .create(input: input, locale: const Locale('de'));

    await container
        .read(scanHistoryRecorderProvider)
        .recordDraft(draft, const Locale('de'));

    final scans = await container.read(historyRepositoryProvider).loadSavedScans();
    expect(scans, hasLength(1));
    expect(scans.single.id, draft.savedScanId);
    expect(scans.single.premiumUnlocked, isFalse);
    expect(scans.single.premiumReport, isNull);
  });

  test('unlock-style save with same id replaces the locked entry', () async {
    final container = await createContainer();
    final draft = container
        .read(currentScanDraftFactoryProvider)
        .create(input: input, locale: const Locale('de'));
    final recorder = container.read(scanHistoryRecorderProvider);
    final repository = container.read(historyRepositoryProvider);

    await recorder.recordDraft(draft, const Locale('de'));
    final locked = (await repository.loadSavedScans()).single;

    await repository.saveScan(
      SavedScan(
        id: locked.id,
        timestampIso8601: locked.timestampIso8601,
        localeCode: locked.localeCode,
        input: locked.input,
        signalProfile: locked.signalProfile,
        teaser: locked.teaser,
        premiumUnlocked: true,
        premiumReport: locked.premiumReport,
        generatorVersion: locked.generatorVersion,
      ),
    );

    final scans = await repository.loadSavedScans();
    expect(scans, hasLength(1));
    expect(scans.single.premiumUnlocked, isTrue);
  });

  test('history keeps at most maxSavedScans entries', () async {
    final container = await createContainer();
    final recorder = container.read(scanHistoryRecorderProvider);
    final factory = container.read(currentScanDraftFactoryProvider);

    for (var i = 0; i < SharedPreferencesHistoryRepository.maxSavedScans + 5; i++) {
      final draft = factory.create(
        input: input.copyWith(personBName: 'Ben$i'),
        locale: const Locale('de'),
      );
      await recorder.recordDraft(draft, const Locale('de'));
    }

    final scans = await container.read(historyRepositoryProvider).loadSavedScans();
    expect(scans, hasLength(SharedPreferencesHistoryRepository.maxSavedScans));
    // Neueste bleiben erhalten
    expect(scans.first.input.personBName, 'Ben54');
  });
}
