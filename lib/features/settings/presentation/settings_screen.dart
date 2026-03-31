import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import 'locale_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.settingsTitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.settingsBody, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          PrimaryButton(
            label: l10n.selectGerman,
            onPressed: () =>
                ref.read(localeProvider.notifier).state = const Locale('de'),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.selectEnglish,
            onPressed: () =>
                ref.read(localeProvider.notifier).state = const Locale('en'),
          ),
        ],
      ),
    );
  }
}
