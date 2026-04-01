import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class PaywallHeroCard extends StatelessWidget {
  const PaywallHeroCard({
    super.key,
    required this.title,
    required this.body,
    this.relevanceText,
  });

  final String title;
  final String body;
  final String? relevanceText;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              body,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
            ),
            if (relevanceText != null) ...[
              const SizedBox(height: 12),
              Text(
                relevanceText!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondaryAccent,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
