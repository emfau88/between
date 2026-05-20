import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/analytics/analytics_events.dart';
import '../../../core/analytics/analytics_service.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/signal_radar_chart.dart';
import '../domain/signal_profile.dart';
import 'current_scan_draft_provider.dart';
import 'widgets/locked_premium_preview_section.dart';
import 'widgets/teaser_headline_card.dart';
import 'widgets/teaser_summary_card.dart';

class TeaserResultScreen extends ConsumerStatefulWidget {
  const TeaserResultScreen({super.key});

  @override
  ConsumerState<TeaserResultScreen> createState() => _TeaserResultScreenState();
}

class _TeaserResultScreenState extends ConsumerState<TeaserResultScreen> {
  var _trackedView = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_trackedView) return;

    final draft = ref.read(currentScanDraftProvider);
    if (draft == null) return;

    _trackedView = true;
    unawaited(
      ref.read(analyticsServiceProvider).track(AnalyticsEvent.teaserViewed),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final draft = ref.watch(currentScanDraftProvider);

    return AppScaffold(
      title: l10n.resultsScreenTitle,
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
      body: draft == null
          ? EmptyState(
              title: l10n.resultsDraftMissingTitle,
              body: l10n.resultsDraftMissingBody,
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TeaserHeadlineCard(
                    title: l10n.resultsHeadlineCardLabel,
                    headline: draft.insightTeaser.headline,
                    personAName: draft.input.personAName,
                    personBName: draft.input.personBName,
                  ),
                  const SizedBox(height: 20),
                  _SignalChartCard(profile: draft.signalProfile),
                  const SizedBox(height: 16),
                  TeaserSummaryCard(
                    title: l10n.resultsTensionCardTitle,
                    body: draft.insightTeaser.tensionLine,
                    icon: Icons.bolt_outlined,
                  ),
                  const SizedBox(height: 12),
                  TeaserSummaryCard(
                    title: l10n.resultsPotentialCardTitle,
                    body: draft.insightTeaser.potentialLine,
                    icon: Icons.favorite_border,
                  ),
                  if (draft.coreDynamic != null) ...[
                    const SizedBox(height: 12),
                    _FreeDynamicCard(
                      title: draft.coreDynamic!.title,
                      body: draft.coreDynamic!.body,
                    ),
                  ],
                  const SizedBox(height: 24),
                  LockedPremiumPreviewSection(
                    title: l10n.resultsLockedPreviewTitle,
                    body: draft.insightTeaser.lockedHook,
                    previewItems: draft.insightTeaser.lockedItems,
                    previewButtonLabel: l10n.resultsUnlockCta,
                    onUnlockPressed: () async {
                      await ref
                          .read(analyticsServiceProvider)
                          .track(AnalyticsEvent.teaserUnlockTapped);

                      if (context.mounted) {
                        context.goNamed(AppRoute.paywall.name);
                      }
                    },
                  ),
                ],
              ),
            ),
    );
  }
}

class _SignalChartCard extends StatelessWidget {
  const _SignalChartCard({required this.profile});

  final SignalProfile profile;

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isGerman ? 'Signal-Profil' : 'Signal Profile',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.secondaryAccent,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              isGerman
                  ? 'Deine Dynamik auf einen Blick'
                  : 'Your dynamic at a glance',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 16),
            SignalRadarChart(profile: profile),
          ],
        ),
      ),
    );
  }
}

class _FreeDynamicCard extends StatelessWidget {
  const _FreeDynamicCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final isGerman = Localizations.localeOf(context).languageCode == 'de';

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.primaryAccent.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryAccent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: AppColors.primaryAccent.withValues(alpha: 0.3),
                  width: 0.5,
                ),
              ),
              child: Text(
                isGerman ? 'Kostenlos' : 'Free insight',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primaryAccent,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
