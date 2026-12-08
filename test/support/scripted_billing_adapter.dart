import 'dart:async';

import 'package:love_insight_scanner/features/paywall/domain/billing_adapter.dart';
import 'package:love_insight_scanner/features/paywall/domain/billing_product.dart';
import 'package:love_insight_scanner/features/paywall/domain/store_purchase.dart';

/// Steuerbarer Billing-Adapter für Tests. Protokolliert Kaufstarts und
/// Abschlüsse; Kauf-Updates lassen sich automatisch oder per [emit] auslösen.
class ScriptedBillingAdapter implements BillingAdapter {
  ScriptedBillingAdapter({
    this.products = defaultProducts,
    this.owned = const OwnedPurchases(purchases: [], isReliable: true),
    this.purchaseOutcome = StorePurchaseStatus.purchased,
    this.launchSucceeds = true,
    this.finalizeSucceeds = true,
    this.onQueryOwned,
  });

  static const defaultProducts = [
    BillingProduct(
      id: 'single_unlock',
      title: 'Unlock this reading',
      subtitle: 'One-time clarity',
      priceLabel: 'EUR 3.99',
      isSubscription: false,
      isHighlighted: false,
    ),
    BillingProduct(
      id: 'subscription_monthly',
      title: 'Unlimited readings',
      subtitle: 'Get clarity without limits',
      priceLabel: 'EUR 9.99',
      isSubscription: true,
      isHighlighted: true,
    ),
  ];

  final List<BillingProduct> products;

  /// Ergebnis von [queryOwnedPurchases].
  OwnedPurchases owned;

  /// Status des Updates nach einem erfolgreichen Kaufstart;
  /// `null` = der Store meldet nichts (Kauf hängt).
  StorePurchaseStatus? purchaseOutcome;

  bool launchSucceeds;
  bool finalizeSucceeds;
  final Future<void> Function()? onQueryOwned;

  final List<String> launchedProductIds = [];
  final List<({String token, bool consume})> finalized = [];
  final StreamController<StorePurchase> _updates =
      StreamController<StorePurchase>.broadcast();
  var _tokenCounter = 0;

  @override
  Stream<StorePurchase> get purchaseUpdates => _updates.stream;

  void emit(StorePurchase purchase) => _updates.add(purchase);

  @override
  Future<List<BillingProduct>> loadProducts() async => products;

  @override
  Future<bool> launchPurchase(
    String productId, {
    required bool consumable,
  }) async {
    launchedProductIds.add(productId);
    if (!launchSucceeds) {
      return false;
    }

    final outcome = purchaseOutcome;
    if (outcome != null) {
      final paid =
          outcome == StorePurchaseStatus.purchased ||
          outcome == StorePurchaseStatus.pending;
      _updates.add(
        StorePurchase(
          productId: productId,
          purchaseToken: paid ? 'token-${++_tokenCounter}' : '',
          status: outcome,
        ),
      );
    }
    return true;
  }

  @override
  Future<OwnedPurchases> queryOwnedPurchases() async {
    await onQueryOwned?.call();
    return owned;
  }

  @override
  Future<bool> finalizePurchase(
    StorePurchase purchase, {
    required bool consume,
  }) async {
    finalized.add((token: purchase.purchaseToken, consume: consume));
    return finalizeSucceeds;
  }
}
