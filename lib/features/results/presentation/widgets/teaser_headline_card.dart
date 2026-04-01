import 'package:flutter/material.dart';

class TeaserHeadlineCard extends StatelessWidget {
  const TeaserHeadlineCard({
    super.key,
    required this.title,
    required this.headline,
    required this.namesLabel,
  });

  final String title;
  final String headline;
  final String namesLabel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(headline, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(namesLabel, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
