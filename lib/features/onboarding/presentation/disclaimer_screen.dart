import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../shared/widgets/app_scaffold.dart';

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.placeholderLabel,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.disclaimerTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Text(l10n.disclaimerBody),
        ],
      ),
    );
  }
}
