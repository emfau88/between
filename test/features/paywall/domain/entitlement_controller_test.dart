import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_purchase_result.dart';
import 'package:love_insight_scanner/features/paywall/domain/entitlement_provider.dart';
import 'package:love_insight_scanner/features/paywall/domain/restore_outcome.dart';
import 'package:love_insight_scanner/features/paywall/domain/store_purchase.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/scripted_billing_adapter.dart';

const _single = 'singleunlock';
const _monthly = 'subscription_monthly';
const _premiumKey = 'settings.billing.premium_access';
const _creditsKey = 'settings.billing.unlock_credits';

StorePurchase _owned(
  String productId,
  String token, {
  StorePurchaseStatus status = StorePurchaseStatus.purchased,
}) => StorePurchase(productId: productId, purchaseToken: token, status: status);

OwnedPurchases _ownedList(List<StorePurchase> purchases) =>
    OwnedPurchases(purchases: purchases, isReliable: true);

Future<(ProviderContainer, SharedPreferences)> _setUp(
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
  // Controller anlegen, damit er Kauf-Updates abonniert.
  container.read(entitlementProvider);
  return (container, sharedPreferences);
}

/// Lässt asynchron zugestellte Stream-Events verarbeiten.
Future<void> _settle() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  group('Einzel-Report', () {
    test(
      'Kauf ergibt genau ein Guthaben und wird beim Store verbraucht',
      () async {
        final adapter = ScriptedBillingAdapter();
        final (container, prefs) = await _setUp(adapter);

        final result = await container
            .read(entitlementProvider.notifier)
            .purchase(_single);

        expect(result, BillingPurchaseResult.purchased);
        final state = container.read(entitlementProvider);
        expect(state.unlockCredits, 1);
        expect(state.hasPremiumAccess, isFalse);
        expect(prefs.getInt(_creditsKey), 1);
        expect(prefs.getBool(_premiumKey), isNot(true));
        expect(adapter.finalized, [(token: 'token-1', consume: true)]);
      },
    );

    test(
      'kann wiederholt gekauft werden – jeder Kauf wird verbraucht',
      () async {
        final adapter = ScriptedBillingAdapter();
        final (container, _) = await _setUp(adapter);
        final controller = container.read(entitlementProvider.notifier);

        await controller.purchase(_single);
        await controller.purchase(_single);

        expect(container.read(entitlementProvider).unlockCredits, 2);
        expect(adapter.launchedProductIds, [_single, _single]);
        expect(adapter.finalized.every((f) => f.consume), isTrue);
      },
    );

    test(
      'derselbe Kauf, mehrfach gemeldet, wird nur einmal gutgeschrieben',
      () async {
        // Verbrauchen schlägt fehl → Store meldet den Kauf beim nächsten
        // Abgleich erneut.
        final adapter = ScriptedBillingAdapter(finalizeSucceeds: false);
        final (container, _) = await _setUp(adapter);
        final controller = container.read(entitlementProvider.notifier);

        await controller.purchase(_single);
        adapter.owned = _ownedList([_owned(_single, 'token-1')]);
        await controller.syncWithStore();
        adapter.emit(_owned(_single, 'token-1'));
        await _settle();

        expect(container.read(entitlementProvider).unlockCredits, 1);
        // Verbrauchen wird bei jeder Meldung erneut versucht.
        expect(adapter.finalized.length, 3);
      },
    );

    test('Wiederherstellen gibt für einen Einzelkauf nie Abo-Zugang', () async {
      final adapter = ScriptedBillingAdapter(
        owned: _ownedList([_owned(_single, 'old-token')]),
      );
      final (container, prefs) = await _setUp(adapter);

      final outcome = await container
          .read(entitlementProvider.notifier)
          .restorePurchases();

      expect(outcome, RestoreOutcome.unlockRestored);
      final state = container.read(entitlementProvider);
      expect(state.hasPremiumAccess, isFalse);
      expect(state.unlockCredits, 1);
      expect(prefs.getBool(_premiumKey), isFalse);
      expect(adapter.finalized, [(token: 'old-token', consume: true)]);
    });

    test(
      'Kaufstart scheitert („bereits gekauft“) → liegengebliebener Kauf wird gutgeschrieben',
      () async {
        final adapter = ScriptedBillingAdapter(
          launchSucceeds: false,
          owned: _ownedList([_owned(_single, 'stuck-token')]),
        );
        final (container, _) = await _setUp(adapter);

        final result = await container
            .read(entitlementProvider.notifier)
            .purchase(_single);

        expect(result, BillingPurchaseResult.purchased);
        expect(container.read(entitlementProvider).unlockCredits, 1);
      },
    );

    test('Kaufstart scheitert ohne liegengebliebenen Kauf → failed', () async {
      final adapter = ScriptedBillingAdapter(launchSucceeds: false);
      final (container, _) = await _setUp(adapter);

      final result = await container
          .read(entitlementProvider.notifier)
          .purchase(_single);

      expect(result, BillingPurchaseResult.failed);
      expect(container.read(entitlementProvider).unlockCredits, 0);
    });
  });

  group('Abo', () {
    test('Kauf gibt Abo-Zugang und wird bestätigt, nicht verbraucht', () async {
      final adapter = ScriptedBillingAdapter();
      final (container, prefs) = await _setUp(adapter);

      final result = await container
          .read(entitlementProvider.notifier)
          .purchase(_monthly);

      expect(result, BillingPurchaseResult.purchased);
      expect(container.read(entitlementProvider).hasPremiumAccess, isTrue);
      expect(prefs.getBool(_premiumKey), isTrue);
      expect(adapter.finalized, [(token: 'token-1', consume: false)]);
    });

    test(
      'Abgleich entzieht Premium, wenn kein aktives Abo mehr existiert',
      () async {
        final adapter = ScriptedBillingAdapter();
        final (container, prefs) = await _setUp(
          adapter,
          prefs: {_premiumKey: true},
        );
        expect(container.read(entitlementProvider).hasPremiumAccess, isTrue);

        final outcome = await container
            .read(entitlementProvider.notifier)
            .syncWithStore();

        expect(outcome, RestoreOutcome.nothingFound);
        expect(container.read(entitlementProvider).hasPremiumAccess, isFalse);
        expect(prefs.getBool(_premiumKey), isFalse);
      },
    );

    test('Abgleich bestätigt ein aktives Abo', () async {
      final adapter = ScriptedBillingAdapter(
        owned: _ownedList([_owned(_monthly, 'sub-token')]),
      );
      final (container, _) = await _setUp(adapter);

      final outcome = await container
          .read(entitlementProvider.notifier)
          .restorePurchases();

      expect(outcome, RestoreOutcome.subscriptionActive);
      expect(container.read(entitlementProvider).hasPremiumAccess, isTrue);
      expect(adapter.finalized, [(token: 'sub-token', consume: false)]);
    });

    test('ein noch laufendes Alt-Abo (yearly) behält Zugang', () async {
      final adapter = ScriptedBillingAdapter(
        owned: _ownedList([_owned('subscription_yearly', 'yearly-token')]),
      );
      final (container, _) = await _setUp(adapter);

      await container.read(entitlementProvider.notifier).syncWithStore();

      expect(container.read(entitlementProvider).hasPremiumAccess, isTrue);
    });

    test('Store nicht erreichbar → gespeicherter Zugang bleibt', () async {
      final adapter = ScriptedBillingAdapter(
        owned: const OwnedPurchases.unavailable(),
      );
      final (container, _) = await _setUp(adapter, prefs: {_premiumKey: true});

      final outcome = await container
          .read(entitlementProvider.notifier)
          .syncWithStore();

      expect(outcome, RestoreOutcome.storeUnavailable);
      expect(container.read(entitlementProvider).hasPremiumAccess, isTrue);
    });

    test(
      'während eines Abgleichs gekauftes Abo wird nicht wieder entzogen',
      () async {
        final queryGate = Completer<void>();
        final adapter = ScriptedBillingAdapter(
          onQueryOwned: () => queryGate.future,
        );
        final (container, _) = await _setUp(adapter);
        final controller = container.read(entitlementProvider.notifier);

        // Abfrage-Ergebnis (leer) stammt von vor dem Kauf.
        final sync = controller.syncWithStore();
        adapter.emit(_owned(_monthly, 'fresh-sub'));
        await _settle();
        queryGate.complete();
        await sync;

        expect(container.read(entitlementProvider).hasPremiumAccess, isTrue);
      },
    );
  });

  group('ausstehende und abgebrochene Käufe', () {
    test(
      'ausstehende Zahlung schaltet nichts frei, bis sie bezahlt ist',
      () async {
        final adapter = ScriptedBillingAdapter(
          purchaseOutcome: StorePurchaseStatus.pending,
        );
        final (container, _) = await _setUp(adapter);

        final result = await container
            .read(entitlementProvider.notifier)
            .purchase(_single);

        expect(result, BillingPurchaseResult.pending);
        expect(container.read(entitlementProvider).unlockCredits, 0);

        // Zahlung geht später durch – ohne wartenden Button.
        adapter.emit(_owned(_single, 'token-1'));
        await _settle();

        expect(container.read(entitlementProvider).unlockCredits, 1);
      },
    );

    test(
      'ausstehende Käufe im Abgleich geben weder Abo noch Guthaben',
      () async {
        final adapter = ScriptedBillingAdapter(
          owned: _ownedList([
            _owned(_monthly, 'p1', status: StorePurchaseStatus.pending),
            _owned(_single, 'p2', status: StorePurchaseStatus.pending),
          ]),
        );
        final (container, _) = await _setUp(adapter);

        await container.read(entitlementProvider.notifier).syncWithStore();

        final state = container.read(entitlementProvider);
        expect(state.hasPremiumAccess, isFalse);
        expect(state.unlockCredits, 0);
        expect(adapter.finalized, isEmpty);
      },
    );

    test(
      'vom Store als „restored“ gemeldete Käufe schalten nichts frei',
      () async {
        final adapter = ScriptedBillingAdapter();
        final (container, _) = await _setUp(adapter);

        adapter.emit(
          _owned(_monthly, 'r1', status: StorePurchaseStatus.restored),
        );
        adapter.emit(
          _owned(_single, 'r2', status: StorePurchaseStatus.restored),
        );
        await _settle();

        final state = container.read(entitlementProvider);
        expect(state.hasPremiumAccess, isFalse);
        expect(state.unlockCredits, 0);
      },
    );

    test('Abbruch gibt nichts frei', () async {
      final adapter = ScriptedBillingAdapter(
        purchaseOutcome: StorePurchaseStatus.canceled,
      );
      final (container, _) = await _setUp(adapter);

      final result = await container
          .read(entitlementProvider.notifier)
          .purchase(_monthly);

      expect(result, BillingPurchaseResult.canceled);
      expect(container.read(entitlementProvider).hasPremiumAccess, isFalse);
    });

    test(
      'Guthaben und Doppelbuchungs-Schutz überstehen einen Neustart',
      () async {
        final adapter = ScriptedBillingAdapter();
        final (container, prefs) = await _setUp(adapter);
        await container.read(entitlementProvider.notifier).purchase(_single);

        // Nach dem Neustart meldet der Store denselben Kauf erneut (z. B.
        // weil das Verbrauchen nicht durchging) – darf nicht doppelt zählen.
        final restartedAdapter = ScriptedBillingAdapter(
          owned: _ownedList([_owned(_single, 'token-1')]),
        );
        final restarted = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            billingAdapterProvider.overrideWithValue(restartedAdapter),
          ],
        );
        addTearDown(restarted.dispose);

        expect(restarted.read(entitlementProvider).unlockCredits, 1);
        await restarted.read(entitlementProvider.notifier).syncWithStore();
        expect(restarted.read(entitlementProvider).unlockCredits, 1);
      },
    );
  });
}
