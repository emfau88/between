import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../core/analytics/analytics_events.dart';
import '../../../core/analytics/analytics_service.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/empty_state.dart';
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

    if (_trackedView) {
      return;
    }

    final draft = ref.read(currentScanDraftProvider);
    if (draft == null) {
      return;
    }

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
      body: AppBackground(
        overlayOpacity: 0.60,
        child: draft == null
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
                      namesLabel:
                          '${draft.input.personAName} x ${draft.input.personBName}',
                    ),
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
                    const SizedBox(height: 24),
                    LockedPremiumPreviewSection(
                      title: l10n.resultsLockedPreviewTitle,
                      body: draft.insightTeaser.lockedHook,
                      previewItems: [
                        l10n.resultsPreviewItemCoreDynamic,
                        l10n.resultsPreviewItemHiddenImbalance,
                        l10n.resultsPreviewItemTiming,
                      ],
                      buttonLabel: l10n.resultsUnlockCta,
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
      ),
    );
  }
}
