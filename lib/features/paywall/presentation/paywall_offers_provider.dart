import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/pricing_config.dart';
import '../domain/paywall_offer.dart';

final paywallOffersProvider = Provider<List<PaywallOffer>>((ref) {
  final config = PricingConfig.baseline;

  return config.plans
      .map((plan) {
        switch (plan.id) {
          case 'single_unlock':
            return PaywallOffer(
              id: plan.id,
              kind: PaywallOfferKind.singleUnlock,
              title: 'single_unlock',
              priceLabel: plan.priceLabel,
              isRecommended: plan.id == config.recommendedPlanId,
              subtitle: 'single_unlock_subtitle',
            );
          case 'monthly_subscription':
            return PaywallOffer(
              id: plan.id,
              kind: PaywallOfferKind.subscription,
              title: 'monthly_subscription',
              priceLabel: plan.priceLabel,
              isRecommended: plan.id == config.recommendedPlanId,
              subtitle: 'monthly_subscription_subtitle',
              billingPeriodLabel: plan.billingPeriodLabel,
            );
          default:
            throw UnsupportedError('Unsupported pricing plan id: ${plan.id}');
        }
      })
      .toList(growable: false);
});

final selectedPaywallOfferIdProvider = StateProvider.autoDispose<String?>((
  ref,
) {
  return null;
});
