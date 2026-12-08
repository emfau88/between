import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import '../../../core/config/pricing_config.dart';
import '../domain/billing_adapter.dart';
import '../domain/billing_product.dart';
import '../domain/store_purchase.dart';

/// Google-Play-Anbindung. Vergibt selbst keinen Zugang – das macht allein der
/// EntitlementController anhand von [purchaseUpdates] und
/// [queryOwnedPurchases].
class PlayBillingAdapter implements BillingAdapter {
  PlayBillingAdapter({InAppPurchase? inAppPurchase})
    : _inAppPurchase = inAppPurchase ?? InAppPurchase.instance {
    _storeSubscription = _inAppPurchase.purchaseStream.listen(
      _handleStoreUpdates,
      onError: (Object _, StackTrace _) {},
    );
  }

  final InAppPurchase _inAppPurchase;
  late final StreamSubscription<List<PurchaseDetails>> _storeSubscription;
  final StreamController<StorePurchase> _updates =
      StreamController<StorePurchase>.broadcast();
  final Map<String, ProductDetails> _productDetailsById = {};

  /// Native Kaufobjekte nach Kauf-Token – nötig, um Käufe später zu
  /// bestätigen bzw. zu verbrauchen.
  final Map<String, PurchaseDetails> _detailsByToken = {};

  static bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Stream<StorePurchase> get purchaseUpdates => _updates.stream;

  @override
  Future<List<BillingProduct>> loadProducts() async {
    final isAvailable = await _inAppPurchase.isAvailable();
    if (!isAvailable) {
      return const [];
    }

    final response = await _inAppPurchase.queryProductDetails(
      pricingPlans.map((plan) => plan.productId).toSet(),
    );

    for (final product in response.productDetails) {
      _productDetailsById[product.id] = product;
    }

    return pricingPlans
        .map((plan) {
          final product = _productDetailsById[plan.productId];
          if (product == null) {
            return null;
          }

          // fall back to config title if store title looks like a raw ID
          final storeTitle = product.title;
          final titleIsRawId = storeTitle == plan.productId ||
              storeTitle.isEmpty ||
              storeTitle.contains('_');
          return BillingProduct(
            id: plan.productId,
            title: titleIsRawId ? plan.titleEn : storeTitle,
            subtitle: product.description.isEmpty ? plan.subtitleEn : product.description,
            priceLabel: product.price,
            isSubscription: plan.isSubscription,
            isHighlighted: plan.isHighlighted,
          );
        })
        .whereType<BillingProduct>()
        .toList(growable: false);
  }

  @override
  Future<bool> launchPurchase(
    String productId, {
    required bool consumable,
  }) async {
    final product = await _loadProductById(productId);
    if (product == null) {
      return false;
    }

    final param = PurchaseParam(productDetails: product);
    try {
      return consumable
          // Verbraucht wird erst nach der Gutschrift (finalizePurchase),
          // nie automatisch – sonst kann ein bezahlter Kauf verloren gehen.
          ? await _inAppPurchase.buyConsumable(
              purchaseParam: param,
              autoConsume: false,
            )
          : await _inAppPurchase.buyNonConsumable(purchaseParam: param);
    } catch (_) {
      return false;
    }
  }

  @override
  Future<OwnedPurchases> queryOwnedPurchases() async {
    // Nur Google Play liefert hier verlässlich „aktuell aktiv“. Auf anderen
    // Plattformen bleibt der gespeicherte Zugang unverändert.
    if (!_isAndroid) {
      return const OwnedPurchases.unavailable();
    }

    try {
      if (!await _inAppPurchase.isAvailable()) {
        return const OwnedPurchases.unavailable();
      }

      final response = await _inAppPurchase
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
          .queryPastPurchases();
      if (response.error != null) {
        return const OwnedPurchases.unavailable();
      }

      // Liefert aktive Abos (auch gekündigte bis Laufzeitende) und noch
      // nicht verbrauchte Einmalkäufe, jeweils mit echtem Status
      // (purchased/pending).
      return OwnedPurchases(
        purchases: response.pastPurchases.map(_remember).toList(),
        isReliable: true,
      );
    } catch (_) {
      return const OwnedPurchases.unavailable();
    }
  }

  @override
  Future<bool> finalizePurchase(
    StorePurchase purchase, {
    required bool consume,
  }) async {
    final details = _detailsByToken[purchase.purchaseToken];
    if (details == null) {
      return false;
    }

    try {
      if (consume && _isAndroid) {
        final result = await _inAppPurchase
            .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
            .consumePurchase(details);
        final done =
            result.responseCode == BillingResponse.ok ||
            result.responseCode == BillingResponse.itemNotOwned;
        if (done) {
          _detailsByToken.remove(purchase.purchaseToken);
        }
        return done;
      }

      // Android: bestätigt nur, wenn noch nicht bestätigt (idempotent).
      if (_isAndroid || details.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(details);
      }
      _detailsByToken.remove(purchase.purchaseToken);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> dispose() async {
    await _storeSubscription.cancel();
    await _updates.close();
  }

  Future<ProductDetails?> _loadProductById(String productId) async {
    final cached = _productDetailsById[productId];
    if (cached != null) {
      return cached;
    }

    try {
      await loadProducts();
    } catch (_) {
      return null;
    }
    return _productDetailsById[productId];
  }

  void _handleStoreUpdates(List<PurchaseDetails> purchaseDetailsList) {
    for (final details in purchaseDetailsList) {
      final purchase = _remember(details);

      // Abbrüche/Fehler direkt abschließen (iOS verlangt das); sie geben
      // keinen Zugang, daher muss der Controller sie nicht bestätigen.
      final isTerminalFailure =
          purchase.status == StorePurchaseStatus.canceled ||
          purchase.status == StorePurchaseStatus.failed;
      if (isTerminalFailure && details.pendingCompletePurchase) {
        unawaited(
          _inAppPurchase.completePurchase(details).catchError((Object _) {}),
        );
      }

      if (!_updates.isClosed) {
        _updates.add(purchase);
      }
    }
  }

  StorePurchase _remember(PurchaseDetails details) {
    final token = details.verificationData.serverVerificationData;
    if (token.isNotEmpty) {
      _detailsByToken[token] = details;
    }
    return StorePurchase(
      productId: details.productID,
      purchaseToken: token,
      status: _mapStatus(details),
    );
  }

  StorePurchaseStatus _mapStatus(PurchaseDetails details) {
    switch (details.status) {
      case PurchaseStatus.pending:
        return StorePurchaseStatus.pending;
      case PurchaseStatus.purchased:
        return StorePurchaseStatus.purchased;
      case PurchaseStatus.restored:
        return StorePurchaseStatus.restored;
      case PurchaseStatus.canceled:
        return StorePurchaseStatus.canceled;
      case PurchaseStatus.error:
        final code = details.error?.code.toLowerCase() ?? '';
        return code.contains('cancel')
            ? StorePurchaseStatus.canceled
            : StorePurchaseStatus.failed;
    }
  }
}
