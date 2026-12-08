import '../domain/billing_adapter.dart';
import '../domain/billing_product.dart';
import '../domain/store_purchase.dart';

/// Inerter Adapter ohne Store: keine Produkte, keine Käufe.
class FakeBillingAdapter implements BillingAdapter {
  const FakeBillingAdapter();

  @override
  Future<List<BillingProduct>> loadProducts() async => const [];

  @override
  Stream<StorePurchase> get purchaseUpdates => const Stream.empty();

  @override
  Future<bool> launchPurchase(
    String productId, {
    required bool consumable,
  }) async => false;

  @override
  Future<OwnedPurchases> queryOwnedPurchases() async =>
      const OwnedPurchases.unavailable();

  @override
  Future<bool> finalizePurchase(
    StorePurchase purchase, {
    required bool consume,
  }) async => false;
}
