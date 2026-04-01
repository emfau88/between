enum PaywallOfferKind { singleUnlock, subscription }

class PaywallOffer {
  const PaywallOffer({
    required this.id,
    required this.kind,
    required this.title,
    required this.priceLabel,
    required this.isRecommended,
    this.subtitle,
    this.billingPeriodLabel,
  });

  final String id;
  final PaywallOfferKind kind;
  final String title;
  final String priceLabel;
  final bool isRecommended;
  final String? subtitle;
  final String? billingPeriodLabel;
}
