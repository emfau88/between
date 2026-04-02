import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/locale/app_locale_controller.dart';
import '../../../app/startup/startup_flow.dart';
import '../../../core/analytics/analytics_events.dart';
import '../../../core/analytics/analytics_service.dart';

final onboardingFlowProvider =
    NotifierProvider.autoDispose<OnboardingFlowController, OnboardingFlowState>(
      OnboardingFlowController.new,
    );

class OnboardingFlowController
    extends AutoDisposeNotifier<OnboardingFlowState> {
  @override
  OnboardingFlowState build() {
    return const OnboardingFlowState();
  }

  Future<void> continueFromIntro() {
    return ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.onboardingIntroContinued);
  }

  void toggleDisclaimerAcceptance(bool value) {
    state = state.copyWith(hasAcceptedDisclaimerCheckbox: value);
  }

  Future<bool> submitDisclaimer() async {
    final languageCode =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'de'
        ? 'de'
        : 'en';

    await ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.disclaimerAccepted);
    await ref
        .read(disclaimerAcceptanceProvider.notifier)
        .acceptCurrentDisclaimer();
    await ref
        .read(appLocaleProvider.notifier)
        .setLocale(Locale(languageCode));
    await ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.onboardingLanguageConfirmed);
    await ref.read(onboardingCompletionProvider.notifier).markCompleted();
    await ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.onboardingCompleted);
    return true;
  }

  void selectLocale(Locale locale) {
    state = state.copyWith(selectedLocale: locale);
  }

  Future<bool> completeLanguageSelection() async {
    final selectedLocale = state.selectedLocale;

    if (selectedLocale == null) {
      return false;
    }

    await ref.read(appLocaleProvider.notifier).setLocale(selectedLocale);
    await ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.onboardingLanguageConfirmed);
    await ref.read(onboardingCompletionProvider.notifier).markCompleted();
    await ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.onboardingCompleted);
    return true;
  }
}

class OnboardingFlowState {
  const OnboardingFlowState({
    this.hasAcceptedDisclaimerCheckbox = false,
    this.selectedLocale,
  });

  final bool hasAcceptedDisclaimerCheckbox;
  final Locale? selectedLocale;

  bool get canSubmitDisclaimer => hasAcceptedDisclaimerCheckbox;
  bool get canSubmitLanguage => selectedLocale != null;

  OnboardingFlowState copyWith({
    bool? hasAcceptedDisclaimerCheckbox,
    Locale? selectedLocale,
    bool clearSelectedLocale = false,
  }) {
    return OnboardingFlowState(
      hasAcceptedDisclaimerCheckbox:
          hasAcceptedDisclaimerCheckbox ?? this.hasAcceptedDisclaimerCheckbox,
      selectedLocale: clearSelectedLocale
          ? null
          : selectedLocale ?? this.selectedLocale,
    );
  }
}
