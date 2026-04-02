import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/domain/settings_repository_provider.dart';

enum OnboardingGateStep { consentRequired, completionRequired, complete }

final onboardingGateStepProvider = Provider<OnboardingGateStep>((ref) {
  final disclaimerAccepted = ref.watch(disclaimerAcceptanceProvider);
  final onboardingCompleted = ref.watch(onboardingCompletionProvider);

  if (!disclaimerAccepted) {
    return OnboardingGateStep.consentRequired;
  }

  return onboardingCompleted
      ? OnboardingGateStep.complete
      : OnboardingGateStep.completionRequired;
});

final disclaimerAcceptanceProvider =
    NotifierProvider<DisclaimerAcceptanceController, bool>(
      DisclaimerAcceptanceController.new,
    );

class DisclaimerAcceptanceController extends Notifier<bool> {
  @override
  bool build() {
    return ref.watch(settingsRepositoryProvider).loadDisclaimer().accepted;
  }

  Future<void> acceptCurrentDisclaimer() async {
    state = true;
    await ref.read(settingsRepositoryProvider).acceptCurrentDisclaimer();
  }
}

final onboardingCompletionProvider =
    NotifierProvider<OnboardingCompletionController, bool>(
      OnboardingCompletionController.new,
    );

class OnboardingCompletionController extends Notifier<bool> {
  @override
  bool build() {
    return ref.watch(settingsRepositoryProvider).loadOnboardingCompleted();
  }

  Future<void> markCompleted() async {
    state = true;
    await ref.read(settingsRepositoryProvider).saveOnboardingCompleted(true);
  }
}
