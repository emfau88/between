import 'package:flutter_riverpod/flutter_riverpod.dart';

final recentHistoryProvider =
    Provider<AsyncValue<List<RecentHistoryPreviewItem>>>((ref) {
      return const AsyncValue.data([]);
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
