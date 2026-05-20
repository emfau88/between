import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class TeaserHeadlineCard extends StatelessWidget {
  const TeaserHeadlineCard({
    super.key,
    required this.title,
    required this.headline,
    required this.personAName,
    required this.personBName,
  });

  final String title;
  final String headline;
  final String personAName;
  final String personBName;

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
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.secondaryAccent,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  personAName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '×',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
                Text(
                  personBName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              headline,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.textPrimary,
                height: 1.25,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
