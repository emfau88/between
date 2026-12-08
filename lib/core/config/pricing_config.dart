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
    productId: 'singleunlock',
    title: 'Einzelner Report',
    titleEn: 'Single Report',
    subtitle: 'Einmalige Zahlung – kein Abo',
    subtitleEn: 'One-time payment – no subscription',
    priceLabel: 'EUR 1.99',
    isSubscription: false,
    isHighlighted: false,
  ),
];

/// Früher angebotene Abo-IDs. Werden nicht mehr verkauft, aber ein noch
/// laufendes Abo muss weiterhin Zugang geben.
const legacySubscriptionProductIds = {'subscription_yearly'};

/// Abo-Produkt laut Konfiguration (inklusive [legacySubscriptionProductIds]).
bool isSubscriptionProductId(String productId) =>
    legacySubscriptionProductIds.contains(productId) ||
    pricingPlans.any(
      (plan) => plan.productId == productId && plan.isSubscription,
    );

/// Einmalkauf, der genau einen Report freischaltet und danach beim Store
/// verbraucht wird, damit er erneut gekauft werden kann.
bool isSingleUnlockProductId(String productId) => pricingPlans.any(
  (plan) => plan.productId == productId && !plan.isSubscription,
);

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
