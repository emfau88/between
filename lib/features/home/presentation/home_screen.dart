import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.homeTitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.homeIntro, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          PrimaryButton(label: l10n.homePrimaryCta, onPressed: () {}),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.selectGerman,
            onPressed: () => context.goNamed(AppRoute.language.name),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.homeSettingsCta,
            onPressed: () => context.goNamed(AppRoute.settings.name),
          ),
        ],
      ),
    );
  }
}
