import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../features/history/presentation/recent_history_provider.dart';

class RecentHistoryPreviewCard extends StatelessWidget {
  const RecentHistoryPreviewCard({
    super.key,
    required this.item,
    required this.unlockedLabel,
    required this.lockedLabel,
    this.onTap,
  });

  final RecentHistoryPreviewItem item;
  final String unlockedLabel;
  final String lockedLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                item.subtitle,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              Text(
                item.isUnlocked ? unlockedLabel : lockedLabel,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.secondaryAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
