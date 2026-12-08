import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/pricing_config.dart';
import '../../settings/domain/settings_repository_provider.dart';
import '../data/play_billing_adapter.dart';
import 'billing_adapter.dart';
import 'billing_product.dart';
import 'billing_purchase_result.dart';
import 'entitlement_state.dart';
import 'restore_outcome.dart';
import 'store_purchase.dart';

final billingAdapterProvider = Provider<BillingAdapter>((ref) {
  final adapter = PlayBillingAdapter();
  ref.onDispose(() {
    adapter.dispose();
  });
  return adapter;
});

final billingProductsProvider = FutureProvider<List<BillingProduct>>((
  ref,
) async {
  return ref.watch(billingAdapterProvider).loadProducts();
});

final entitlementProvider =
    NotifierProvider<EntitlementController, EntitlementState>(
      EntitlementController.new,
    );

/// So lange wartet der Kauf-Button auf das Store-Ergebnis. Ein Kauf, der
/// später eintrifft, wird trotzdem gutgeschrieben – er läuft über
/// [BillingAdapter.purchaseUpdates], nicht über den wartenden Button.
const purchaseResultTimeout = Duration(minutes: 3);

/// Obergrenze für gemerkte Kauf-Tokens (älteste fallen heraus).
const _maxRememberedPurchaseTokens = 100;

/// Einzige Stelle, die aus Store-Käufen Zugang macht.
///
/// - Abo: Zugang nur, solange der Store es als aktiv meldet. Jeder
///   erfolgreiche Abgleich ([syncWithStore]) setzt den Zugang neu und
///   entzieht ihn nach Kündigung/Ablauf.
/// - Einzel-Report: wird genau einmal pro Kauf-Token als Guthaben
///   gutgeschrieben und danach beim Store verbraucht, damit er erneut
///   kaufbar ist. Ein Einzelkauf gibt nie Abo-Zugang.
class EntitlementController extends Notifier<EntitlementState> {
  final Map<String, Completer<BillingPurchaseResult>> _waitingPurchases = {};
  var _subscriptionGrantEpoch = 0;

  /// Bereits gutgeschriebene Kauf-Tokens, älteste zuerst.
  late List<String> _processedPurchaseTokens;

  @override
  EntitlementState build() {
    final repository = ref.watch(settingsRepositoryProvider);
    _processedPurchaseTokens = repository
        .loadProcessedPurchaseTokens()
        .toList();
    final updates = ref
        .watch(billingAdapterProvider)
        .purchaseUpdates
        .listen(_onPurchaseUpdate);
    ref.onDispose(updates.cancel);

    return EntitlementState(
      hasPremiumAccess: repository.loadPremiumAccess(),
      unlockCredits: repository.loadUnlockCredits(),
    );
  }

  /// Startet einen Kauf und wartet auf das Store-Ergebnis. Bei
  /// [BillingPurchaseResult.purchased] ist Abo-Zugang bzw. Guthaben bereits
  /// gespeichert.
  Future<BillingPurchaseResult> purchase(String productId) async {
    if (_waitingPurchases.containsKey(productId)) {
      return BillingPurchaseResult.failed;
    }

    final consumable = isSingleUnlockProductId(productId);
    final completer = Completer<BillingPurchaseResult>();
    _waitingPurchases[productId] = completer;

    try {
      final launched = await ref
          .read(billingAdapterProvider)
          .launchPurchase(productId, consumable: consumable);

      if (!launched) {
        // Häufigste Ursache bei Einmalkäufen: ein früherer Kauf wurde nie
        // verbraucht („bereits gekauft“). Der Abgleich schreibt ihn gut.
        if (consumable) {
          final creditsBefore = state.unlockCredits;
          await syncWithStore();
          if (state.unlockCredits > creditsBefore) {
            return BillingPurchaseResult.purchased;
          }
        }
        return completer.isCompleted
            ? await completer.future
            : BillingPurchaseResult.failed;
      }

      return await completer.future.timeout(
        purchaseResultTimeout,
        onTimeout: () => BillingPurchaseResult.pending,
      );
    } finally {
      if (identical(_waitingPurchases[productId], completer)) {
        _waitingPurchases.remove(productId);
      }
    }
  }

  /// Gleicht den Zugang mit den aktuell besessenen Käufen ab. Läuft beim
  /// App-Start und über „Käufe wiederherstellen“.
  ///
  /// Ist der Store nicht erreichbar, bleibt der gespeicherte Zugang
  /// unverändert.
  Future<RestoreOutcome> syncWithStore() async {
    final epochAtStart = _subscriptionGrantEpoch;
    final creditsBefore = state.unlockCredits;

    final OwnedPurchases owned;
    try {
      owned = await ref.read(billingAdapterProvider).queryOwnedPurchases();
    } catch (_) {
      return RestoreOutcome.storeUnavailable;
    }
    if (!owned.isReliable) {
      return RestoreOutcome.storeUnavailable;
    }

    var hasActiveSubscription = false;
    for (final purchase in owned.purchases) {
      // Ausstehende Zahlungen schalten nichts frei.
      if (purchase.status != StorePurchaseStatus.purchased) {
        continue;
      }
      if (isSubscriptionProductId(purchase.productId)) {
        hasActiveSubscription = true;
        // Bestätigt ein evtl. noch unbestätigtes Abo (sonst erstattet
        // Google Play es nach drei Tagen automatisch).
        await _finalize(purchase, consume: false);
      } else if (isSingleUnlockProductId(purchase.productId)) {
        await _creditOnce(purchase.purchaseToken);
        await _finalize(purchase, consume: true);
      }
    }

    // Ein Abo, das während der Abfrage gekauft wurde, nicht wieder entziehen.
    final grantedMeanwhile = _subscriptionGrantEpoch != epochAtStart;
    await _setPremiumAccess(hasActiveSubscription || grantedMeanwhile);

    if (hasActiveSubscription) {
      return RestoreOutcome.subscriptionActive;
    }
    if (state.unlockCredits > creditsBefore) {
      return RestoreOutcome.unlockRestored;
    }
    return RestoreOutcome.nothingFound;
  }

  /// „Käufe wiederherstellen“. `null`, wenn bereits ein Abgleich läuft.
  Future<RestoreOutcome?> restorePurchases() async {
    if (state.isRestoring) {
      return null;
    }

    state = state.copyWith(isRestoring: true);
    try {
      return await syncWithStore();
    } finally {
      state = state.copyWith(isRestoring: false);
    }
  }

  /// Löst einen bezahlten Einzel-Report ein. `false`, wenn keiner offen ist.
  Future<bool> consumeUnlockCredit() async {
    if (state.unlockCredits <= 0) {
      return false;
    }

    state = state.copyWith(unlockCredits: state.unlockCredits - 1);
    await ref
        .read(settingsRepositoryProvider)
        .saveUnlockCredits(state.unlockCredits);
    return true;
  }

  void _onPurchaseUpdate(StorePurchase purchase) {
    unawaited(_handlePurchaseUpdate(purchase));
  }

  Future<void> _handlePurchaseUpdate(StorePurchase purchase) async {
    try {
      await _applyPurchaseUpdate(purchase);
    } catch (_) {
      _completeWaiting(purchase.productId, BillingPurchaseResult.failed);
    }
  }

  Future<void> _applyPurchaseUpdate(StorePurchase purchase) async {
    switch (purchase.status) {
      case StorePurchaseStatus.pending:
        _completeWaiting(purchase.productId, BillingPurchaseResult.pending);
      case StorePurchaseStatus.canceled:
        _completeWaiting(purchase.productId, BillingPurchaseResult.canceled);
      case StorePurchaseStatus.failed:
        _completeWaiting(purchase.productId, BillingPurchaseResult.failed);
      case StorePurchaseStatus.restored:
        // Schaltet nichts frei (kann z. B. auch ausstehende Zahlungen
        // enthalten); Zugang entsteht nur über [syncWithStore].
        await _finalize(purchase, consume: false);
      case StorePurchaseStatus.purchased:
        final granted = await _grant(purchase);
        _completeWaiting(
          purchase.productId,
          granted
              ? BillingPurchaseResult.purchased
              : BillingPurchaseResult.failed,
        );
    }
  }

  Future<bool> _grant(StorePurchase purchase) async {
    if (isSubscriptionProductId(purchase.productId)) {
      _subscriptionGrantEpoch++;
      await _setPremiumAccess(true);
      await _finalize(purchase, consume: false);
      return true;
    }

    if (isSingleUnlockProductId(purchase.productId)) {
      // Erst Guthaben sichern, dann beim Store verbrauchen: schlägt das
      // Verbrauchen fehl, holt der nächste Abgleich es nach – ohne doppelte
      // Gutschrift.
      await _creditOnce(purchase.purchaseToken);
      await _finalize(purchase, consume: true);
      return true;
    }

    // Unbekanntes Produkt: kein Zugang, nicht bestätigen.
    return false;
  }

  /// Schreibt ein Guthaben gut, sofern dieser Kauf-Token noch nicht verbucht
  /// wurde. Prüfen und Merken laufen ohne `await` dazwischen, damit zwei
  /// gleichzeitige Meldungen desselben Kaufs nicht doppelt zählen.
  Future<void> _creditOnce(String purchaseToken) async {
    if (purchaseToken.isNotEmpty) {
      if (_processedPurchaseTokens.contains(purchaseToken)) {
        return;
      }
      _processedPurchaseTokens.add(purchaseToken);
      final overflow =
          _processedPurchaseTokens.length - _maxRememberedPurchaseTokens;
      if (overflow > 0) {
        _processedPurchaseTokens.removeRange(0, overflow);
      }
    }
    state = state.copyWith(unlockCredits: state.unlockCredits + 1);

    final repository = ref.read(settingsRepositoryProvider);
    await repository.saveProcessedPurchaseTokens(
      List.of(_processedPurchaseTokens),
    );
    await repository.saveUnlockCredits(state.unlockCredits);
  }

  Future<void> _setPremiumAccess(bool hasPremiumAccess) async {
    if (state.hasPremiumAccess != hasPremiumAccess) {
      state = state.copyWith(hasPremiumAccess: hasPremiumAccess);
    }
    await ref
        .read(settingsRepositoryProvider)
        .savePremiumAccess(hasPremiumAccess);
  }

  Future<void> _finalize(
    StorePurchase purchase, {
    required bool consume,
  }) async {
    try {
      await ref
          .read(billingAdapterProvider)
          .finalizePurchase(purchase, consume: consume);
    } catch (_) {
      // Wird beim nächsten Abgleich erneut versucht.
    }
  }

  void _completeWaiting(String productId, BillingPurchaseResult result) {
    final completer = _waitingPurchases[productId];
    if (completer != null && !completer.isCompleted) {
      completer.complete(result);
    }
  }
}
