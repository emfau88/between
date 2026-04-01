import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_background.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import 'onboarding_flow_controller.dart';
import 'widgets/onboarding_info_card.dart';
import 'widgets/onboarding_stage_layout.dart';

class OnboardingIntroScreen extends ConsumerWidget {
  const OnboardingIntroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.appTitle,
      body: AppBackground(
        overlayOpacity: 0.18,
        child: OnboardingStageLayout(
          stepLabel: l10n.onboardingStepOne,
          title: l10n.onboardingIntroTitle,
          description: l10n.onboardingIntroBody,
          children: [
            OnboardingInfoCard(
              title: l10n.onboardingIntroCardOneTitle,
              body: l10n.onboardingIntroCardOneBody,
            ),
            const SizedBox(height: 12),
            OnboardingInfoCard(
              title: l10n.onboardingIntroCardTwoTitle,
              body: l10n.onboardingIntroCardTwoBody,
            ),
            const SizedBox(height: 12),
            OnboardingInfoCard(
              title: l10n.onboardingIntroCardThreeTitle,
              body: l10n.onboardingIntroCardThreeBody,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: l10n.continueLabel,
              onPressed: () async {
                await ref
                    .read(onboardingFlowProvider.notifier)
                    .continueFromIntro();

                if (context.mounted) {
                  context.goNamed(AppRoute.disclaimer.name);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
