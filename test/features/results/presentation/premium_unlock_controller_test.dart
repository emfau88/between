import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/history/domain/history_repository_provider.dart';
import 'package:love_insight_scanner/features/paywall/domain/entitlement_provider.dart';
import 'package:love_insight_scanner/features/paywall/domain/store_purchase.dart';
import 'package:love_insight_scanner/features/results/domain/insight_generation_providers.dart';
import 'package:love_insight_scanner/features/results/presentation/current_scan_draft_provider.dart';
import 'package:love_insight_scanner/features/results/presentation/premium_unlock_controller.dart';
import 'package:love_insight_scanner/features/scanner/domain/current_concern.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/situationship_enums.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/scripted_billing_adapter.dart';

const _locale = Locale('de');
const _premiumKey = 'settings.billing.premium_access';
const _creditsKey = 'settings.billing.unlock_credits';

const _input = ScanInput(
  personAName: 'Lena',
  personBName: 'Jonas',
  relationshipType: RelationshipType.situationship,
  currentConcern: CurrentConcern.mixedSignals,
  situationshipClarity: SituationshipClarity.hintedNotNamed,
  commitmentAvoidance: CommitmentAvoidance.themMore,
  emotionalBalance: EmotionalBalance.iInvestMore,
  stayReason: StayReason.connectionFeelsReal,
  situationshipDirection: SituationshipDirection.goingInCircles,
);

Future<ProviderContainer> _setUp(
  ScriptedBillingAdapter adapter, {
  Map<String, Object> prefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sharedPreferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      billingAdapterProvider.overrideWithValue(adapter),
    ],
  );
  addTearDown(container.dispose);
  container.read(entitlementProvider);

  final draft = container
      .read(currentScanDraftFactoryProvider)
      .create(input: _input, locale: _locale);
  container.read(currentScanDraftProvider.notifier).save(draft);
  return container;
}

Future<PremiumUnlockResult> _unlock(
  ProviderContainer container, {
  String? offerId,
}) {
  return container
      .read(premiumUnlockControllerProvider)
      .unlockCurrentDraft(offerId: offerId, locale: _locale);
}

void main() {
  test(
    'Einzelkauf schaltet genau diesen Report frei und löst das Guthaben ein',
    () async {
      final adapter = ScriptedBillingAdapter();
      final container = await _setUp(adapter);

      final result = await _unlock(container, offerId: 'singleunlock');

      expect(result.status, PremiumUnlockStatus.unlocked);
      expect(result.savedScan?.premiumUnlocked, isTrue);
      final state = container.read(entitlementProvider);
      expect(state.unlockCredits, 0);
      expect(state.hasPremiumAccess, isFalse);
      final saved = await container
          .read(historyRepositoryProvider)
          .loadSavedScans();
      expect(saved.single.premiumReport, isNotNull);
    },
  );

  test('offenes Guthaben schaltet ohne neuen Kauf frei', () async {
    final adapter = ScriptedBillingAdapter();
    final container = await _setUp(adapter, prefs: {_creditsKey: 1});

    final result = await _unlock(container);

    expect(result.status, PremiumUnlockStatus.unlocked);
    expect(adapter.launchedProductIds, isEmpty);
    expect(container.read(entitlementProvider).unlockCredits, 0);
  });

  test('aktives Abo schaltet frei, ohne Guthaben zu verbrauchen', () async {
    final adapter = ScriptedBillingAdapter();
    final container = await _setUp(
      adapter,
      prefs: {_premiumKey: true, _creditsKey: 1},
    );

    final result = await _unlock(container, offerId: 'singleunlock');

    expect(result.status, PremiumUnlockStatus.unlocked);
    expect(adapter.launchedProductIds, isEmpty);
    expect(container.read(entitlementProvider).unlockCredits, 1);
  });

  test('abgebrochener Kauf speichert nichts', () async {
    final adapter = ScriptedBillingAdapter(
      purchaseOutcome: StorePurchaseStatus.canceled,
    );
    final container = await _setUp(adapter);

    final result = await _unlock(container, offerId: 'singleunlock');

    expect(result.status, PremiumUnlockStatus.canceled);
    final saved = await container
        .read(historyRepositoryProvider)
        .loadSavedScans();
    expect(saved, isEmpty);
  });

  test('ausstehende Zahlung schaltet noch nicht frei', () async {
    final adapter = ScriptedBillingAdapter(
      purchaseOutcome: StorePurchaseStatus.pending,
    );
    final container = await _setUp(adapter);

    final result = await _unlock(container, offerId: 'singleunlock');

    expect(result.status, PremiumUnlockStatus.pending);
    final saved = await container
        .read(historyRepositoryProvider)
        .loadSavedScans();
    expect(saved, isEmpty);
  });

  test('ohne Zugang und ohne Angebot wird nichts freigeschaltet', () async {
    final container = await _setUp(ScriptedBillingAdapter());

    final result = await _unlock(container);

    expect(result.status, PremiumUnlockStatus.failed);
  });
}
