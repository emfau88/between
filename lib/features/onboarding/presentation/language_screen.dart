import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../settings/presentation/locale_provider.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.placeholderLabel,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.languageTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Text(l10n.languageBody),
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
