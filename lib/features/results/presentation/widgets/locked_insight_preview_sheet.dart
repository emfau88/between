import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/primary_button.dart';

class LockedInsightPreviewSheet extends StatelessWidget {
  const LockedInsightPreviewSheet({
    super.key,
    required this.title,
    required this.previewText,
    required this.buttonLabel,
    required this.onUnlockPressed,
  });

  final String title;
  final String previewText;
  final String buttonLabel;
  final VoidCallback onUnlockPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.cardBorder,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Text(
              previewText,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            PrimaryButton(label: buttonLabel, onPressed: onUnlockPressed),
          ],
        ),
      ),
    );
  }
}
