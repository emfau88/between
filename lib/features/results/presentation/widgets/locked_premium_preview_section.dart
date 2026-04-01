import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../domain/locked_teaser_item.dart';
import 'locked_insight_preview_sheet.dart';

class LockedPremiumPreviewSection extends StatelessWidget {
  const LockedPremiumPreviewSection({
    super.key,
    required this.title,
    required this.body,
    required this.previewItems,
    required this.previewButtonLabel,
    required this.onUnlockPressed,
  });

  final String title;
  final String body;
  final List<LockedTeaserItem> previewItems;
  final String previewButtonLabel;
  final VoidCallback onUnlockPressed;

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
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            ),
            if (previewItems.isNotEmpty) ...[
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useTwoColumns = constraints.maxWidth >= 520;
                  final cardWidth = useTwoColumns
                      ? (constraints.maxWidth - 10) / 2
                      : constraints.maxWidth;

                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final item in previewItems)
                        SizedBox(
                          width: cardWidth,
                          child: _LockedPreviewCard(
                            item: item,
                            onTap: () {
                              showModalBottomSheet<void>(
                                context: context,
                                backgroundColor: AppColors.background,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24),
                                  ),
                                ),
                                builder: (sheetContext) {
                                  return LockedInsightPreviewSheet(
                                    title: item.title,
                                    previewText: item.previewText,
                                    buttonLabel: previewButtonLabel,
                                    onUnlockPressed: () {
                                      Navigator.of(sheetContext).pop();
                                      onUnlockPressed();
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
            const SizedBox(height: 12),
            PrimaryButton(
              label: previewButtonLabel,
              onPressed: onUnlockPressed,
            ),
          ],
        ),
      ),
    );
  }
}

class _LockedPreviewCard extends StatelessWidget {
  const _LockedPreviewCard({required this.item, required this.onTap});

  final LockedTeaserItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 86,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    border: Border.all(color: AppColors.cardBorder, width: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: Container(color: Colors.transparent),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.lock,
                        size: 18,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 11,
                          color: AppColors.textMuted,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
