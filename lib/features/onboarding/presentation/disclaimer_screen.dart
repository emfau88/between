import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import 'onboarding_flow_controller.dart';
import 'widgets/onboarding_stage_layout.dart';

class DisclaimerScreen extends ConsumerWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final flowState = ref.watch(onboardingFlowProvider);

    return AppScaffold(
      title: l10n.disclaimerTitle,
      body: OnboardingStageLayout(
        stepLabel: l10n.onboardingStepTwo,
        title: l10n.disclaimerTitle,
        description: l10n.disclaimerBody,
        children: [
          Card(
            color: Colors.transparent,
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Color(0x1AFFFFFF), width: 0.5),
            ),
            child: CheckboxListTile(
              activeColor: const Color(0xFF9333EA),
              checkColor: Colors.white,
              side: const BorderSide(color: Color(0xFFA78BCA), width: 1.5),
              value: flowState.hasAcceptedDisclaimerCheckbox,
              onChanged: (value) {
                ref
                    .read(onboardingFlowProvider.notifier)
                    .toggleDisclaimerAcceptance(value ?? false);
              },
              title: Text(l10n.disclaimerCheckboxLabel),
              subtitle: Text(l10n.disclaimerCheckboxHint),
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            label: l10n.acceptDisclaimerLabel,
            onPressed: () async {
              final success = await ref
                  .read(onboardingFlowProvider.notifier)
                  .submitDisclaimer();

              if (success && context.mounted) {
                context.goNamed(AppRoute.home.name);
              }
            },
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.legalTitle,
            onPressed: () => context.goNamed(AppRoute.legal.name),
          ),
        ],
      ),
    );
  }
}
