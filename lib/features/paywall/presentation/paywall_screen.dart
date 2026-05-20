import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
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
    final locale = Localizations.localeOf(context);
    final isDe = locale.languageCode == 'de';

    return AppScaffold(
      title: isDe ? 'Premium freischalten' : 'Unlock Premium',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Emotionale Headline
            _PaywallHeroSection(
              isDe: isDe,
              personAName: draft?.input.personAName,
              personBName: draft?.input.personBName,
            ),
            const SizedBox(height: 16),

            // Testimonial
            _TestimonialCard(isDe: isDe),
            const SizedBox(height: 16),

            // Geblurrtes Preview-Snippet
            if (draft?.coreDynamic != null)
              _BlurredPreviewCard(
                isDe: isDe,
                previewText: draft!.coreDynamic!.body,
              ),
            if (draft?.coreDynamic != null) const SizedBox(height: 20),

            // Was du freischaltest
            _UnlockBulletList(isDe: isDe),
            const SizedBox(height: 24),

            // Offer Cards + CTA
            if (draft == null)
              _NoScanError(isDe: isDe)
            else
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
                        ? 'Produkte derzeit nicht verfügbar'
                        : 'Products currently unavailable',
                    body: isDe
                        ? 'Prüfe deine Verbindung und versuche es erneut.'
                        : 'Check your connection and try again.',
                  ),
                ],
              ),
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
          onTap: () =>
              ref.read(selectedPaywallOfferIdProvider.notifier).state = offer.id,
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
            : () => _handleUnlockTap(locale: locale, offerId: selectedOffer.id),
      ),
      const SizedBox(height: 16),
      PaywallRestoreEntry(
        label: isDe ? 'Käufe wiederherstellen' : 'Restore purchases',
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
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleRestoreTap() async {
    await ref.read(entitlementProvider.notifier).restorePurchases();
  }
}

// ─── Subwidgets ────────────────────────────────────────────────────────────────

class _TestimonialCard extends StatelessWidget {
  const _TestimonialCard({required this.isDe});

  final bool isDe;

  @override
  Widget build(BuildContext context) {
    final quote = isDe
        ? '"Ich hab nicht erwartet, dass das so trifft. Es hat in Worte gefasst, was ich selbst nicht benennen konnte."'
        : '"I didn\'t expect it to be this accurate. It put words to exactly what I couldn\'t figure out."';

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(
                5,
                (_) => const Icon(Icons.star, size: 12, color: Colors.amber),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              quote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaywallHeroSection extends StatelessWidget {
  const _PaywallHeroSection({
    required this.isDe,
    required this.personAName,
    required this.personBName,
  });

  final bool isDe;
  final String? personAName;
  final String? personBName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isDe
              ? 'Du weißt was du fühlst.\nJetzt versteh warum.'
              : 'You know what you feel.\nNow understand why.',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        if (personAName != null && personBName != null) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                personAName!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primaryAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '×',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              Text(
                personBName!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primaryAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        Text(
          isDe
              ? 'Dein vollständiger Report wartet — 7 Sektionen, direkt auf deine Situation.'
              : 'Your full report is waiting — 7 sections, mapped directly to your situation.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _BlurredPreviewCard extends StatelessWidget {
  const _BlurredPreviewCard({
    required this.isDe,
    required this.previewText,
  });

  final bool isDe;
  final String previewText;

  @override
  Widget build(BuildContext context) {
    // Erste ~70 Zeichen lesbar, Rest gebluurt
    final visibleLength = previewText.length > 70 ? 70 : previewText.length;
    final visiblePart = previewText.substring(0, visibleLength);
    final hiddenPart = previewText.length > visibleLength
        ? previewText.substring(visibleLength)
        : '';

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.primaryAccent.withValues(alpha: 0.25),
          width: 0.8,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.lock_outline,
                    size: 14,
                    color: AppColors.secondaryAccent,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isDe ? 'Darunter liegt noch mehr' : 'There\'s more beneath this',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.secondaryAccent,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Stack(
                children: [
                  RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.55,
                      ),
                      children: [
                        TextSpan(text: visiblePart),
                        if (hiddenPart.isNotEmpty)
                          TextSpan(
                            text: hiddenPart,
                            style: const TextStyle(
                              color: Colors.transparent,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (hiddenPart.isNotEmpty)
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: ClipRect(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.transparent,
                                    AppColors.background.withValues(alpha: 0.5),
                                    AppColors.background.withValues(alpha: 0.92),
                                  ],
                                  stops: const [0.0, 0.3, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                isDe
                    ? 'Schalte frei um den vollständigen Einblick zu lesen.'
                    : 'Unlock to read the full insight.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primaryAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UnlockBulletList extends StatelessWidget {
  const _UnlockBulletList({required this.isDe});

  final bool isDe;

  @override
  Widget build(BuildContext context) {
    final items = isDe
        ? [
            (Icons.hub_outlined, 'Kerndynamik', 'Was diese Verbindung im Kern antreibt'),
            (Icons.favorite_border, 'Anziehung & Kitt', 'Chemie und Bindungsfaktoren'),
            (Icons.bolt_outlined, 'Reibung', 'Wo der eigentliche Druck sitzt'),
            (Icons.balance_outlined, 'Verborgene Schieflage', 'Machtverhältnisse und Ungleichgewicht'),
            (Icons.timeline_outlined, 'Zukunftsausblick', 'Wohin sich die Situation entwickelt'),
            (Icons.lightbulb_outline, 'Orientierung', 'Was du jetzt konkret tun kannst'),
            (Icons.checklist_outlined, 'Rot / Grün', 'Klare Warnsignale und positive Zeichen'),
          ]
        : [
            (Icons.hub_outlined, 'Core Dynamic', 'What drives this connection at its core'),
            (Icons.favorite_border, 'Attraction & Glue', 'Chemistry and bonding factors'),
            (Icons.bolt_outlined, 'Friction', 'Where the real pressure sits'),
            (Icons.balance_outlined, 'Hidden Imbalance', 'Power dynamics and inequality'),
            (Icons.timeline_outlined, 'Timing Outlook', 'Where the situation is heading'),
            (Icons.lightbulb_outline, 'Guidance', 'What you can concretely do now'),
            (Icons.checklist_outlined, 'Red / Green', 'Clear warning signs and positive signals'),
          ];

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isDe ? 'Was du freischaltest' : 'What you unlock',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            for (final (icon, title, desc) in items) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryAccent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, size: 14, color: AppColors.primaryAccent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          desc,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textMuted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _NoScanError extends StatelessWidget {
  const _NoScanError({required this.isDe});

  final bool isDe;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          isDe ? 'Kein aktiver Scan gefunden.' : 'No active scan found.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onErrorContainer,
          ),
        ),
      ),
    );
  }
}
