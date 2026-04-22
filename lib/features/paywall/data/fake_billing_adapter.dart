import '../domain/billing_adapter.dart';
import '../domain/billing_product.dart';
import '../domain/billing_purchase_result.dart';

class FakeBillingAdapter implements BillingAdapter {
  const FakeBillingAdapter();

  @override
  Future<List<BillingProduct>> loadProducts() async => const [];

  @override
  Future<BillingPurchaseResult> purchase(String offerId) async {
    return BillingPurchaseResult.failed;
  }

  @override
  Future<BillingPurchaseResult> restorePurchases() async {
    return BillingPurchaseResult.failed;
  }
}
