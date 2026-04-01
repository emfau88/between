import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../features/history/presentation/recent_history_provider.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/loading_state.dart';
import 'widgets/home_header_card.dart';
import 'widgets/new_scan_cta_card.dart';
import 'widgets/recent_history_preview_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final recentHistory = ref.watch(recentHistoryProvider);

    return AppScaffold(
      title: l10n.homeTitle,
      actions: [
        IconButton(
          tooltip: l10n.homeSettingsCta,
          onPressed: () => context.goNamed(AppRoute.settings.name),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
      body: AppBackground(
        overlayOpacity: 0.60,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeaderCard(
                title: l10n.homeWelcomeTitle,
                body: l10n.homeIntro,
              ),
              const SizedBox(height: 16),
              NewScanCtaCard(
                title: l10n.homePrimaryCardTitle,
                body: l10n.homePrimaryCardBody,
                buttonLabel: l10n.homePrimaryCta,
                onPressed: () => context.goNamed(AppRoute.scan.name),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.homeRecentSectionTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              recentHistory.when(
                data: (items) {
                  if (items.isEmpty) {
                    return EmptyState(
                      title: l10n.homeHistoryEmptyTitle,
                      body: l10n.homeHistoryEmptyBody,
                    );
                  }

                  final item = items.first;
                  return RecentHistoryPreviewCard(
                    item: item,
                    unlockedLabel: l10n.homeRecentUnlockedLabel,
                    lockedLabel: l10n.homeRecentLockedLabel,
                  );
                },
                loading: () =>
                    LoadingState(label: l10n.homeHistoryLoadingLabel),
                error: (_, _) => ErrorState(
                  title: l10n.homeHistoryErrorTitle,
                  body: l10n.homeHistoryErrorBody,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
