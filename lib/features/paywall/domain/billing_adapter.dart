import 'billing_product.dart';
import 'billing_purchase_result.dart';

abstract interface class BillingAdapter {
  Future<List<BillingProduct>> loadProducts();

  Future<BillingPurchaseResult> purchase(String offerId);

  Future<BillingPurchaseResult> restorePurchases();
}
