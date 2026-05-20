import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../settings/domain/settings_repository_provider.dart';
import 'onboarding_flow_controller.dart';
import 'widgets/onboarding_info_card.dart';
import 'widgets/onboarding_stage_layout.dart';

class OnboardingIntroScreen extends ConsumerStatefulWidget {
  const OnboardingIntroScreen({super.key});

  @override
  ConsumerState<OnboardingIntroScreen> createState() =>
      _OnboardingIntroScreenState();
}

class _OnboardingIntroScreenState extends ConsumerState<OnboardingIntroScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.appTitle,
      body: OnboardingStageLayout(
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
          const SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder, width: 0.5),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: TextField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: l10n.onboardingNameLabel,
                hintText: l10n.onboardingNameHint,
                labelStyle: TextStyle(color: AppColors.textMuted),
                hintStyle: TextStyle(
                  color: AppColors.textMuted.withValues(alpha: 0.6),
                ),
                border: InputBorder.none,
              ),
              textCapitalization: TextCapitalization.words,
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: l10n.continueLabel,
            onPressed: () async {
              final name = _nameController.text.trim();
              if (name.isNotEmpty) {
                await ref
                    .read(settingsRepositoryProvider)
                    .saveUserName(name);
              }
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
    );
  }
}
