import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../shared/widgets/app_scaffold.dart';

class HomeScanPlaceholderScreen extends StatelessWidget {
  const HomeScanPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.scanPlaceholderTitle,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.scanPlaceholderTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.scanPlaceholderBody),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
