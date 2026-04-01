import 'package:flutter/material.dart';

import '../../../../shared/widgets/primary_button.dart';

class LockedPremiumPreviewSection extends StatelessWidget {
  const LockedPremiumPreviewSection({
    super.key,
    required this.title,
    required this.body,
    required this.previewItems,
    required this.buttonLabel,
    required this.onUnlockPressed,
  });

  final String title;
  final String body;
  final List<String> previewItems;
  final String buttonLabel;
  final VoidCallback onUnlockPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(body, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),
            for (final item in previewItems) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 3),
                    child: Icon(Icons.lock_outline, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(item)),
                ],
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 10),
            PrimaryButton(label: buttonLabel, onPressed: onUnlockPressed),
          ],
        ),
      ),
    );
  }
}
