import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import 'onboarding_flow_controller.dart';
import 'widgets/language_option_card.dart';
import 'widgets/onboarding_stage_layout.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final flowState = ref.watch(onboardingFlowProvider);

    return AppScaffold(
      title: l10n.languageTitle,
      body: AppBackground(
        overlayOpacity: 0.18,
        child: OnboardingStageLayout(
          stepLabel: l10n.onboardingStepThree,
          title: l10n.languageTitle,
          description: l10n.languageBody,
          children: [
            LanguageOptionCard(
              title: l10n.selectGerman,
              subtitle: l10n.languageGermanDescription,
              selected: flowState.selectedLocale?.languageCode == 'de',
              onTap: () => ref
                  .read(onboardingFlowProvider.notifier)
                  .selectLocale(const Locale('de')),
            ),
            const SizedBox(height: 12),
            LanguageOptionCard(
              title: l10n.selectEnglish,
              subtitle: l10n.languageEnglishDescription,
              selected: flowState.selectedLocale?.languageCode == 'en',
              onTap: () => ref
                  .read(onboardingFlowProvider.notifier)
                  .selectLocale(const Locale('en')),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.languageContinueHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: l10n.finishOnboardingLabel,
              onPressed: flowState.canSubmitLanguage
                  ? () async {
                      final success = await ref
                          .read(onboardingFlowProvider.notifier)
                          .completeLanguageSelection();

                      if (success && context.mounted) {
                        context.goNamed(AppRoute.home.name);
                      }
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
