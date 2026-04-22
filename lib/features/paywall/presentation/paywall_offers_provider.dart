import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entitlement_provider.dart';
import '../domain/paywall_offer.dart';

final paywallOffersProvider = FutureProvider<List<PaywallOffer>>((ref) async {
  final products = await ref.watch(billingProductsProvider.future);

  return products
      .map(
        (product) => PaywallOffer(
          id: product.id,
          kind: product.isSubscription
              ? PaywallOfferKind.subscription
              : PaywallOfferKind.singleUnlock,
          title: product.title,
          subtitle: product.subtitle,
          priceLabel: product.priceLabel,
          isRecommended: product.isHighlighted,
          isHighlighted: product.isHighlighted,
        ),
      )
      .toList(growable: false);
});

final selectedPaywallOfferIdProvider = StateProvider.autoDispose<String?>((ref) {
  return null;
});
