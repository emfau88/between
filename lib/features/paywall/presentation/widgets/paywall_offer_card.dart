import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class PaywallOfferCard extends StatelessWidget {
  const PaywallOfferCard({
    super.key,
    required this.title,
    required this.priceLabel,
    required this.subtitle,
    required this.selected,
    required this.isRecommended,
    required this.onTap,
    this.billingPeriodLabel,
    this.recommendedLabel,
  });

  final String title;
  final String priceLabel;
  final String subtitle;
  final bool selected;
  final bool isRecommended;
  final VoidCallback onTap;
  final String? billingPeriodLabel;
  final String? recommendedLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: selected ? colorScheme.primary : colorScheme.outlineVariant,
          width: selected ? 1 : 0.5,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  if (isRecommended && recommendedLabel != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: AppColors.cardBorder,
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        recommendedLabel!,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                priceLabel,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (billingPeriodLabel != null) ...[
                const SizedBox(height: 4),
                Text(
                  billingPeriodLabel!,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
                ),
              ],
              const SizedBox(height: 10),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
