const pricingPlans = [
  StaticPricingPlan(
    productId: 'subscription_monthly',
    title: 'Unbegrenzt',
    titleEn: 'Unlimited',
    subtitle: 'Alle Reports, jederzeit',
    subtitleEn: 'All reports, anytime',
    priceLabel: 'EUR 6.99 / Monat',
    priceLabelEn: 'EUR 6.99 / month',
    isSubscription: true,
    isHighlighted: true,
  ),
  StaticPricingPlan(
    productId: 'single_unlock',
    title: 'Einzelner Report',
    titleEn: 'Single Report',
    subtitle: 'Einmalig freischalten',
    subtitleEn: 'One-time unlock',
    priceLabel: 'EUR 1.99',
    isSubscription: false,
    isHighlighted: false,
  ),
];

class StaticPricingPlan {
  const StaticPricingPlan({
    required this.productId,
    required this.title,
    required this.titleEn,
    required this.subtitle,
    required this.subtitleEn,
    required this.priceLabel,
    this.priceLabelEn,
    required this.isSubscription,
    this.isHighlighted = false,
  });

  final String productId;
  final String title;
  final String titleEn;
  final String subtitle;
  final String subtitleEn;
  final String priceLabel;
  final String? priceLabelEn;
  final bool isSubscription;
  final bool isHighlighted;
}
