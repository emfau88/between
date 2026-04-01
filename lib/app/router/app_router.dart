import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/disclaimer_screen.dart';
import '../../features/onboarding/presentation/language_screen.dart';
import '../../features/onboarding/presentation/onboarding_intro_screen.dart';
import '../../features/paywall/presentation/paywall_screen.dart';
import '../../features/results/presentation/premium_report_screen.dart';
import '../../features/results/presentation/teaser_result_screen.dart';
import '../../features/scanner/presentation/scan_input_screen.dart';
import '../../features/settings/presentation/legal_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../startup/startup_flow.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboardingGateStep = ref.watch(onboardingGateStepProvider);

  return GoRouter(
    initialLocation: AppRoute.startup.path,
    redirect: (context, state) {
      final location = state.matchedLocation;
      final onboardingOnlyLocations = <String>{
        AppRoute.startup.path,
        AppRoute.onboardingIntro.path,
        AppRoute.disclaimer.path,
        AppRoute.language.path,
      };

      if (onboardingGateStep == OnboardingGateStep.consentRequired) {
        if (location == AppRoute.startup.path) {
          return AppRoute.onboardingIntro.path;
        }

        if (location == AppRoute.home.path ||
            location == AppRoute.scan.path ||
            location == AppRoute.results.path ||
            location == AppRoute.paywall.path ||
            location == AppRoute.premiumReport.path ||
            location == AppRoute.settings.path ||
            location == AppRoute.language.path) {
          return AppRoute.onboardingIntro.path;
        }
      }

      if (onboardingGateStep == OnboardingGateStep.languageRequired) {
        if (location == AppRoute.startup.path ||
            location == AppRoute.onboardingIntro.path ||
            location == AppRoute.disclaimer.path ||
            location == AppRoute.home.path ||
            location == AppRoute.scan.path ||
            location == AppRoute.results.path ||
            location == AppRoute.paywall.path ||
            location == AppRoute.premiumReport.path ||
            location == AppRoute.settings.path) {
          return AppRoute.language.path;
        }
      }

      if (onboardingGateStep == OnboardingGateStep.complete &&
          onboardingOnlyLocations.contains(location)) {
        return AppRoute.home.path;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoute.startup.path,
        name: AppRoute.startup.name,
        builder: (context, state) => const OnboardingIntroScreen(),
      ),
      GoRoute(
        path: AppRoute.onboardingIntro.path,
        name: AppRoute.onboardingIntro.name,
        builder: (context, state) => const OnboardingIntroScreen(),
      ),
      GoRoute(
        path: AppRoute.disclaimer.path,
        name: AppRoute.disclaimer.name,
        builder: (context, state) => const DisclaimerScreen(),
      ),
      GoRoute(
        path: AppRoute.language.path,
        name: AppRoute.language.name,
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoute.scan.path,
        name: AppRoute.scan.name,
        builder: (context, state) => const ScanInputScreen(),
      ),
      GoRoute(
        path: AppRoute.results.path,
        name: AppRoute.results.name,
        builder: (context, state) => const TeaserResultScreen(),
      ),
      GoRoute(
        path: AppRoute.paywall.path,
        name: AppRoute.paywall.name,
        builder: (context, state) => const PaywallScreen(),
      ),
      GoRoute(
        path: AppRoute.premiumReport.path,
        name: AppRoute.premiumReport.name,
        builder: (context, state) => const PremiumReportScreen(),
      ),
      GoRoute(
        path: AppRoute.settings.path,
        name: AppRoute.settings.name,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoute.legal.path,
        name: AppRoute.legal.name,
        builder: (context, state) => const LegalScreen(),
      ),
    ],
  );
});

enum AppRoute {
  startup('/startup'),
  onboardingIntro('/onboarding'),
  disclaimer('/onboarding/disclaimer'),
  language('/onboarding/language'),
  home('/'),
  scan('/scan'),
  results('/results'),
  paywall('/paywall'),
  premiumReport('/report'),
  settings('/settings'),
  legal('/settings/legal');

  const AppRoute(this.path);

  final String path;
}
