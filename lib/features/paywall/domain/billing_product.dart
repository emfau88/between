class BillingProduct {
  const BillingProduct({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.isSubscription,
    required this.isHighlighted,
  });

  final String id;
  final String title;
  final String subtitle;
  final String priceLabel;
  final bool isSubscription;
  final bool isHighlighted;
}
