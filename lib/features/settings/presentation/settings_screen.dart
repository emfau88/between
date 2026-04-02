import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/locale/app_locale_controller.dart';
import '../../../app/router/app_router.dart';
import '../../../app/startup/startup_flow.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import '../domain/settings_repository_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.settingsTitle,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.goNamed(AppRoute.home.name);
          }
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.settingsBody, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          PrimaryButton(
            label: l10n.selectGerman,
            onPressed: () => ref
                .read(appLocaleProvider.notifier)
                .setLocale(const Locale('de')),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.selectEnglish,
            onPressed: () => ref
                .read(appLocaleProvider.notifier)
                .setLocale(const Locale('en')),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.legalTitle,
            onPressed: () => context.goNamed(AppRoute.legal.name),
          ),
          if (kDebugMode) ...[
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () async {
                  await ref
                      .read(settingsRepositoryProvider)
                      .resetOnboardingForTesting();
                  ref.invalidate(disclaimerAcceptanceProvider);
                  ref.invalidate(onboardingCompletionProvider);

                  if (context.mounted) {
                    context.goNamed(AppRoute.onboardingIntro.name);
                  }
                },
                child: Text(l10n.settingsResetOnboardingLabel),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
