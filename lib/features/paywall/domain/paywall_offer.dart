class PaywallOffer {
  const PaywallOffer({
    required this.id,
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.isRecommended,
    required this.isHighlighted,
  });

  final String id;
  final PaywallOfferKind kind;
  final String title;
  final String subtitle;
  final String priceLabel;
  final bool isRecommended;
  final bool isHighlighted;
}

enum PaywallOfferKind { singleUnlock, subscription }
