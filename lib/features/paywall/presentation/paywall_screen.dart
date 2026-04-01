import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../results/presentation/current_scan_draft_provider.dart';
import '../../results/presentation/premium_unlock_controller.dart';
import '../domain/entitlement_provider.dart';
import '../domain/paywall_offer.dart';
import 'paywall_offers_provider.dart';
import 'widgets/paywall_hero_card.dart';
import 'widgets/paywall_offer_card.dart';
import 'widgets/paywall_restore_entry.dart';

class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final draft = ref.watch(currentScanDraftProvider);
    final offers = ref.watch(paywallOffersProvider);
    final entitlement = ref.watch(entitlementProvider);
    final selectedOfferId = ref.watch(selectedPaywallOfferIdProvider);

    return AppScaffold(
      title: l10n.paywallTitle,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.goNamed(AppRoute.home.name);
          }
        },
      ),
      body: AppBackground(
        overlayOpacity: 0.65,
        child: draft == null
            ? EmptyState(
                title: l10n.resultsDraftMissingTitle,
                body: l10n.resultsDraftMissingBody,
              )
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PaywallHeroCard(
                      title: l10n.paywallHeadline,
                      body: l10n.paywallBody,
                      relevanceText: l10n.paywallRelevanceText(
                        draft.input.personAName,
                        draft.input.personBName,
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (final offer in offers) ...[
                      PaywallOfferCard(
                        title: _titleFor(l10n, offer),
                        priceLabel: offer.priceLabel,
                        billingPeriodLabel: _billingPeriodFor(l10n, offer),
                        subtitle: _subtitleFor(l10n, offer),
                        selected:
                            (selectedOfferId ??
                                _defaultSelectedOfferId(offers)) ==
                            offer.id,
                        isRecommended: offer.isRecommended,
                        recommendedLabel: offer.isRecommended
                            ? l10n.paywallRecommendedBadge
                            : null,
                        onTap: () {
                          ref
                                  .read(selectedPaywallOfferIdProvider.notifier)
                                  .state =
                              offer.id;
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                    PrimaryButton(
                      label: _ctaLabelFor(
                        l10n,
                        _selectedOffer(offers, selectedOfferId),
                      ),
                      onPressed: entitlement.isUnlocking
                          ? null
                          : () async {
                              final selectedOffer = _selectedOffer(
                                offers,
                                selectedOfferId,
                              );

                              ref
                                  .read(entitlementProvider.notifier)
                                  .setUnlocking(true);

                              try {
                                final savedScan = await ref
                                    .read(premiumUnlockControllerProvider)
                                    .unlockCurrentDraft(
                                      offerId: selectedOffer.id,
                                      locale: Localizations.localeOf(context),
                                    );

                                if (savedScan != null && context.mounted) {
                                  context.goNamed(AppRoute.premiumReport.name);
                                }
                              } finally {
                                ref
                                    .read(entitlementProvider.notifier)
                                    .setUnlocking(false);
                              }
                            },
                    ),
                    const SizedBox(height: 8),
                    PaywallRestoreEntry(
                      label: entitlement.isRestoring
                          ? l10n.paywallRestoreInProgressLabel
                          : l10n.paywallRestoreLabel,
                      isLoading: entitlement.isRestoring,
                      onPressed: () {
                        ref
                            .read(entitlementProvider.notifier)
                            .restorePurchases();
                      },
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  String _defaultSelectedOfferId(List<PaywallOffer> offers) {
    return offers.firstWhere((offer) => offer.isRecommended).id;
  }

  PaywallOffer _selectedOffer(
    List<PaywallOffer> offers,
    String? selectedOfferId,
  ) {
    final effectiveId = selectedOfferId ?? _defaultSelectedOfferId(offers);
    return offers.firstWhere((offer) => offer.id == effectiveId);
  }

  String _ctaLabelFor(AppLocalizations l10n, PaywallOffer offer) {
    switch (offer.kind) {
      case PaywallOfferKind.singleUnlock:
        return l10n.paywallSingleUnlockLabel;
      case PaywallOfferKind.subscription:
        return l10n.paywallUnlimitedLabel;
    }
  }

  String _titleFor(AppLocalizations l10n, PaywallOffer offer) {
    switch (offer.kind) {
      case PaywallOfferKind.singleUnlock:
        return l10n.paywallSingleUnlockTitle;
      case PaywallOfferKind.subscription:
        return l10n.paywallSubscriptionTitle;
    }
  }

  String _subtitleFor(AppLocalizations l10n, PaywallOffer offer) {
    switch (offer.kind) {
      case PaywallOfferKind.singleUnlock:
        return l10n.paywallSingleUnlockSubtitle;
      case PaywallOfferKind.subscription:
        return l10n.paywallSubscriptionSubtitle;
    }
  }

  String? _billingPeriodFor(AppLocalizations l10n, PaywallOffer offer) {
    switch (offer.kind) {
      case PaywallOfferKind.singleUnlock:
        return null;
      case PaywallOfferKind.subscription:
        return l10n.paywallSubscriptionPeriodLabel;
    }
  }
}
