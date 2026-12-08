enum BillingPurchaseResult {
  purchased,

  /// Kauf ist beim Store eingegangen, aber noch nicht bezahlt bzw. noch nicht
  /// bestätigt. Wird automatisch gutgeschrieben, sobald er durch ist.
  pending,

  canceled,
  failed,
}
