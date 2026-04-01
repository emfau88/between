class PricingConfig {
  const PricingConfig({required this.plans, required this.recommendedPlanId});

  final List<StaticPricingPlan> plans;
  final String recommendedPlanId;

  static const PricingConfig baseline = PricingConfig(
    plans: [
      StaticPricingPlan(id: 'single_unlock', priceLabel: 'EUR 3.99'),
      StaticPricingPlan(
        id: 'monthly_subscription',
        priceLabel: 'EUR 9.99',
        billingPeriodLabel: 'per month',
      ),
    ],
    recommendedPlanId: 'monthly_subscription',
  );
}

class StaticPricingPlan {
  const StaticPricingPlan({
    required this.id,
    required this.priceLabel,
    this.billingPeriodLabel,
  });

  final String id;
  final String priceLabel;
  final String? billingPeriodLabel;
}
