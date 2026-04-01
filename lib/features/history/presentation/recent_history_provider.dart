import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/history_repository_provider.dart';

final recentHistoryProvider = FutureProvider<List<RecentHistoryPreviewItem>>((
  ref,
) async {
  final scans = await ref.watch(historyRepositoryProvider).loadSavedScans();

  return scans
      .map(
        (scan) => RecentHistoryPreviewItem(
          title: '${scan.input.personAName} x ${scan.input.personBName}',
          subtitle: scan.premiumUnlocked
              ? scan.premiumReport?.coreDynamic.body ?? scan.teaser.headline
              : scan.teaser.headline,
          isUnlocked: scan.premiumUnlocked,
        ),
      )
      .toList(growable: false);
});

class RecentHistoryPreviewItem {
  const RecentHistoryPreviewItem({
    required this.title,
    required this.subtitle,
    required this.isUnlocked,
  });

  final String title;
  final String subtitle;
  final bool isUnlocked;
}
