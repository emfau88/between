class PricingConfig {
  const PricingConfig({
    required this.singleReportPriceLabel,
    required this.subscriptionPriceLabel,
    required this.recommendedPlanId,
  });

  final String singleReportPriceLabel;
  final String subscriptionPriceLabel;
  final String recommendedPlanId;

  static const PricingConfig baseline = PricingConfig(
    singleReportPriceLabel: '3.99',
    subscriptionPriceLabel: '9.99',
    recommendedPlanId: 'monthly_subscription',
  );
}
