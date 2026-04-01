abstract interface class BillingAdapter {
  Future<void> purchase(String offerId);

  Future<void> restorePurchases();
}
