import '../domain/billing_adapter.dart';

class FakeBillingAdapter implements BillingAdapter {
  const FakeBillingAdapter();

  @override
  Future<void> purchase(String offerId) async {}

  @override
  Future<void> restorePurchases() async {}
}
