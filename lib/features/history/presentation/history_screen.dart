import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/loading_state.dart';
import '../../results/domain/composite_scores.dart';
import '../../scanner/presentation/scan_prefill_provider.dart';
import '../domain/saved_scan.dart';
import 'history_groups_provider.dart';
import 'saved_scan_reopener.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = Localizations.localeOf(context);
    final isDe = locale.languageCode == 'de';
    final groupsAsync = ref.watch(historyGroupsProvider);

    return AppScaffold(
      title: isDe ? 'Verlauf' : 'History',
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () => context.goNamed(AppRoute.home.name),
      ),
      body: groupsAsync.when(
        data: (groups) {
          if (groups.isEmpty) {
            return EmptyState(
              icon: Icons.favorite_border,
              title: isDe ? 'Dein Verlauf wartet' : 'Your history is waiting',
              body: isDe
                  ? 'Mach deinen ersten Scan — hier siehst du danach, wie sich deine Verbindungen entwickeln.'
                  : 'Run your first scan — this is where you\'ll watch your connections evolve.',
            );
          }

          return ListView.separated(
            itemCount: groups.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (context, index) => _PersonGroupCard(
              group: groups[index],
              isDe: isDe,
              localeName: locale.toString(),
            ),
          );
        },
        loading: () =>
            LoadingState(label: isDe ? 'Verlauf wird geladen…' : 'Loading history…'),
        error: (_, _) => ErrorState(
          title: isDe ? 'Verlauf nicht verfügbar' : 'History unavailable',
          body: isDe
              ? 'Versuche es später noch einmal.'
              : 'Please try again later.',
        ),
      ),
    );
  }
}

class _PersonGroupCard extends ConsumerWidget {
  const _PersonGroupCard({
    required this.group,
    required this.isDe,
    required this.localeName,
  });

  final HistoryPersonGroup group;
  final bool isDe;
  final String localeName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              group.displayName,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (group.previous != null) ...[
              const SizedBox(height: 6),
              _ProgressionLine(group: group, isDe: isDe),
            ],
            const SizedBox(height: 12),
            for (final scan in group.scans) ...[
              _ScanRow(scan: scan, isDe: isDe, localeName: localeName),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(scanPrefillProvider.notifier).state = ScanPrefill(
                    personBName: group.latest.input.personBName,
                    relationshipType: group.latest.input.relationshipType,
                  );
                  context.goNamed(AppRoute.scan.name);
                },
                icon: const Icon(Icons.refresh, size: 16),
                label: Text(isDe ? 'Verlaufs-Check starten' : 'Run a follow-up check'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryAccent,
                  side: BorderSide(
                    color: AppColors.primaryAccent.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressionLine extends StatelessWidget {
  const _ProgressionLine({required this.group, required this.isDe});

  final HistoryPersonGroup group;
  final bool isDe;

  @override
  Widget build(BuildContext context) {
    final latest = group.latest.signalProfile;
    final previous = group.previous!.signalProfile;
    final attractionDelta =
        attractionCompositeScore(latest) - attractionCompositeScore(previous);
    final frictionDelta =
        frictionCompositeScore(latest) - frictionCompositeScore(previous);

    return Text(
      isDe
          ? 'Seit letztem Scan: Anziehung ${_signed(attractionDelta)} · Reibung ${_signed(frictionDelta)}'
          : 'Since last scan: attraction ${_signed(attractionDelta)} · friction ${_signed(frictionDelta)}',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppColors.secondaryAccent,
      ),
    );
  }

  String _signed(int value) => value >= 0 ? '+$value' : '$value';
}

class _ScanRow extends ConsumerWidget {
  const _ScanRow({
    required this.scan,
    required this.isDe,
    required this.localeName,
  });

  final SavedScan scan;
  final bool isDe;
  final String localeName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = DateFormat.yMMMd(localeName).format(scan.timestamp.toLocal());
    final attraction = attractionCompositeScore(scan.signalProfile);
    final friction = frictionCompositeScore(scan.signalProfile);
    final isUnlocked = scan.premiumUnlocked && scan.premiumReport != null;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        final reopener = ref.read(savedScanReopenerProvider);
        if (isUnlocked) {
          reopener.openPremium(scan);
          context.goNamed(AppRoute.premiumReport.name);
        } else {
          reopener.openTeaser(scan);
          context.goNamed(AppRoute.results.name);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    date,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  isUnlocked
                      ? (isDe ? 'Freigeschaltet' : 'Unlocked')
                      : 'Teaser',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isUnlocked
                        ? AppColors.primaryAccent
                        : AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              scan.teaser.headline,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              isDe
                  ? 'Anziehung $attraction · Reibung $friction'
                  : 'Attraction $attraction · Friction $friction',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
