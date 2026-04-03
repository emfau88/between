import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/pricing_config.dart';
import '../domain/paywall_offer.dart';

final paywallOffersProvider = Provider<List<PaywallOffer>>((ref) {
  return pricingPlans.map((plan) {
    return PaywallOffer(
      id: plan.productId,
      kind: plan.isSubscription
          ? PaywallOfferKind.subscription
          : PaywallOfferKind.singleUnlock,
      title: plan.title,
      subtitle: plan.subtitle,
      priceLabel: plan.priceLabel,
      isRecommended: plan.isHighlighted,
      isHighlighted: plan.isHighlighted,
    );
  }).toList(growable: false);
});

final selectedPaywallOfferIdProvider = StateProvider.autoDispose<String?>((
  ref,
) {
  return null;
});
