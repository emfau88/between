import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../core/config/pricing_config.dart';
import '../domain/billing_adapter.dart';
import '../domain/billing_product.dart';
import '../domain/billing_purchase_result.dart';

class PlayBillingAdapter implements BillingAdapter {
  PlayBillingAdapter({InAppPurchase? inAppPurchase})
    : _inAppPurchase = inAppPurchase ?? InAppPurchase.instance {
    _purchaseSubscription = _inAppPurchase.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: _handlePurchaseStreamError,
    );
  }

  final InAppPurchase _inAppPurchase;
  late final StreamSubscription<List<PurchaseDetails>> _purchaseSubscription;
  final Map<String, ProductDetails> _productDetailsById = {};

  Completer<BillingPurchaseResult>? _purchaseCompleter;
  String? _pendingOfferId;
  Completer<BillingPurchaseResult>? _restoreCompleter;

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
  Future<BillingPurchaseResult> purchase(String offerId) async {
    final product = await _loadProductById(offerId);
    if (product == null) {
      return BillingPurchaseResult.failed;
    }

    final existingCompleter = _purchaseCompleter;
    if (existingCompleter != null && !existingCompleter.isCompleted) {
      return BillingPurchaseResult.failed;
    }

    _pendingOfferId = offerId;
    final completer = Completer<BillingPurchaseResult>();
    _purchaseCompleter = completer;

    try {
      final launched = await _inAppPurchase.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );
      if (!launched) {
        return BillingPurchaseResult.failed;
      }

      return await completer.future.timeout(
        const Duration(minutes: 1),
        onTimeout: () => BillingPurchaseResult.failed,
      );
    } finally {
      _pendingOfferId = null;
      _purchaseCompleter = null;
    }
  }

  @override
  Future<BillingPurchaseResult> restorePurchases() async {
    final existingCompleter = _restoreCompleter;
    if (existingCompleter != null && !existingCompleter.isCompleted) {
      return BillingPurchaseResult.failed;
    }

    final completer = Completer<BillingPurchaseResult>();
    _restoreCompleter = completer;

    try {
      await _inAppPurchase.restorePurchases();

      return await completer.future.timeout(
        const Duration(seconds: 10),
        onTimeout: () => BillingPurchaseResult.failed,
      );
    } finally {
      _restoreCompleter = null;
    }
  }

  Future<void> dispose() async {
    await _purchaseSubscription.cancel();
  }

  Future<ProductDetails?> _loadProductById(String offerId) async {
    final cached = _productDetailsById[offerId];
    if (cached != null) {
      return cached;
    }

    await loadProducts();
    return _productDetailsById[offerId];
  }

  void _handlePurchaseUpdates(List<PurchaseDetails> purchaseDetailsList) {
    for (final purchase in purchaseDetailsList) {
      unawaited(_completePendingPurchase(purchase));

      final result = _mapPurchaseResult(purchase);
      if (result == null) {
        continue;
      }

      if (_pendingOfferId == purchase.productID) {
        final completer = _purchaseCompleter;
        if (completer != null && !completer.isCompleted) {
          completer.complete(result);
        }
      }

      if (purchase.status == PurchaseStatus.restored ||
          purchase.status == PurchaseStatus.purchased) {
        final restoreCompleter = _restoreCompleter;
        if (restoreCompleter != null && !restoreCompleter.isCompleted) {
          restoreCompleter.complete(BillingPurchaseResult.restored);
        }
      }
    }
  }

  void _handlePurchaseStreamError(Object error, StackTrace stackTrace) {
    final purchaseCompleter = _purchaseCompleter;
    if (purchaseCompleter != null && !purchaseCompleter.isCompleted) {
      purchaseCompleter.complete(BillingPurchaseResult.failed);
    }

    final restoreCompleter = _restoreCompleter;
    if (restoreCompleter != null && !restoreCompleter.isCompleted) {
      restoreCompleter.complete(BillingPurchaseResult.failed);
    }
  }

  Future<void> _completePendingPurchase(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) {
      return;
    }

    await _inAppPurchase.completePurchase(purchase);
  }

  BillingPurchaseResult? _mapPurchaseResult(PurchaseDetails purchase) {
    switch (purchase.status) {
      case PurchaseStatus.pending:
        return null;
      case PurchaseStatus.purchased:
        return BillingPurchaseResult.purchased;
      case PurchaseStatus.restored:
        return BillingPurchaseResult.restored;
      case PurchaseStatus.error:
        final code = purchase.error?.code.toLowerCase() ?? '';
        if (code.contains('cancel')) {
          return BillingPurchaseResult.canceled;
        }
        return BillingPurchaseResult.failed;
      case PurchaseStatus.canceled:
        return BillingPurchaseResult.canceled;
    }
  }
}
