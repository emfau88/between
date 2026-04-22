import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/loading_state.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../results/presentation/current_scan_draft_provider.dart';
import '../../results/presentation/premium_unlock_controller.dart';
import '../domain/entitlement_provider.dart';
import '../domain/entitlement_state.dart';
import '../domain/paywall_offer.dart';
import 'paywall_offers_provider.dart';
import 'widgets/paywall_hero_card.dart';
import 'widgets/paywall_offer_card.dart';
import 'widgets/paywall_restore_entry.dart';

class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(currentScanDraftProvider);
    final offersAsync = ref.watch(paywallOffersProvider);
    final entitlementState = ref.watch(entitlementProvider);
    final selectedOfferId = ref.watch(selectedPaywallOfferIdProvider);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final isDe = locale.languageCode == 'de';

    return AppScaffold(
      title: isDe ? 'Premium freischalten' : 'Unlock Premium',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PaywallHeroCard(
              title: isDe ? 'Dein vollstandiger Report' : 'Your full report',
              body: isDe
                  ? 'Schalte alle 7 Sektionen frei und versteh was wirklich passiert.'
                  : 'Unlock all 7 sections and understand what is really happening.',
            ),
            const SizedBox(height: 24),
            if (draft == null) ...[
              Card(
                color: theme.colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    isDe
                        ? 'Kein aktiver Scan gefunden.'
                        : 'No active scan found.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ] else ...[
              Text(
                isDe ? 'Wahle eine Option.' : 'Choose an option.',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                isDe
                    ? 'Einmalig oder unbegrenzt - du entscheidest.'
                    : 'One-time or unlimited - your choice.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 24),
              ...offersAsync.when(
                data: (offers) => _buildOffersSection(
                  offers: offers,
                  selectedOfferId: selectedOfferId,
                  entitlementState: entitlementState,
                  locale: locale,
                  isDe: isDe,
                ),
                loading: () => [
                  LoadingState(
                    label: isDe
                        ? 'Produkte werden geladen...'
                        : 'Loading products...',
                  ),
                ],
                error: (_, _) => [
                  ErrorState(
                    title: isDe
                        ? 'Produkte derzeit nicht verfugbar'
                        : 'Products currently unavailable',
                    body: isDe
                        ? 'Prufe die Play-Console-Produkte und versuche es erneut.'
                        : 'Check the Play Console products and try again.',
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOffersSection({
    required List<PaywallOffer> offers,
    required String? selectedOfferId,
    required EntitlementState entitlementState,
    required Locale locale,
    required bool isDe,
  }) {
    final selectedOffer = offers
        .where((offer) => offer.id == selectedOfferId)
        .firstOrNull;

    return [
      for (final offer in offers) ...[
        PaywallOfferCard(
          title: offer.title,
          priceLabel: offer.priceLabel,
          subtitle: offer.subtitle,
          selected: offer.id == selectedOfferId,
          isRecommended: offer.isHighlighted,
          recommendedLabel: offer.isHighlighted
              ? (isDe ? 'Empfohlen' : 'Recommended')
              : null,
          onTap: () => ref.read(selectedPaywallOfferIdProvider.notifier).state =
              offer.id,
        ),
        const SizedBox(height: 12),
      ],
      const SizedBox(height: 16),
      PrimaryButton(
        label: selectedOffer?.kind == PaywallOfferKind.subscription
            ? (isDe ? 'Abo starten' : 'Start subscription')
            : (isDe ? 'Report freischalten' : 'Unlock report'),
        onPressed: (_isLoading || selectedOffer == null)
            ? null
            : () => _handleUnlockTap(
                  locale: locale,
                  offerId: selectedOffer.id,
                ),
      ),
      const SizedBox(height: 16),
      PaywallRestoreEntry(
        label: isDe ? 'Kaufe wiederherstellen' : 'Restore purchases',
        isLoading: entitlementState.isRestoring,
        onPressed: _handleRestoreTap,
      ),
    ];
  }

  Future<void> _handleUnlockTap({
    required Locale locale,
    required String offerId,
  }) async {
    setState(() => _isLoading = true);
    try {
      final savedScan = await ref
          .read(premiumUnlockControllerProvider)
          .unlockCurrentDraft(offerId: offerId, locale: locale);

      if (savedScan != null && mounted) {
        context.goNamed(AppRoute.premiumReport.name);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleRestoreTap() async {
    await ref.read(entitlementProvider.notifier).restorePurchases();
  }
}
