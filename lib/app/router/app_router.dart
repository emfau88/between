import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/notifications/pending_deep_link_provider.dart';
import '../../features/history/presentation/history_screen.dart';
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
import 'app_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboardingGateStep = ref.watch(onboardingGateStepProvider);
  // Kaltstart über Notification-Tap: direkt zur Ziel-Route (Onboarding-Gate
  // greift weiterhin über den Redirect).
  final pendingDeepLink = ref.read(pendingDeepLinkProvider);
  final initialLocation = pendingDeepLink == AppRoute.history.name
      ? AppRoute.history.path
      : AppRoute.startup.path;
  if (pendingDeepLink != null) {
    Future.microtask(() {
      ref.read(pendingDeepLinkProvider.notifier).state = null;
    });
  }

  return GoRouter(
    initialLocation: initialLocation,
    redirect: (context, state) {
      final location = state.matchedLocation;
      final onboardingOnlyLocations = <String>{
        AppRoute.startup.path,
        AppRoute.onboardingIntro.path,
        AppRoute.disclaimer.path,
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
            location == AppRoute.history.path ||
            location == AppRoute.settings.path) {
          return AppRoute.onboardingIntro.path;
        }
      }

      if (onboardingGateStep == OnboardingGateStep.completionRequired) {
        if (location == AppRoute.startup.path ||
            location == AppRoute.onboardingIntro.path ||
            location == AppRoute.home.path ||
            location == AppRoute.scan.path ||
            location == AppRoute.results.path ||
            location == AppRoute.paywall.path ||
            location == AppRoute.premiumReport.path ||
            location == AppRoute.history.path ||
            location == AppRoute.settings.path) {
          return AppRoute.disclaimer.path;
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
        pageBuilder: (context, state) =>
            buildAppPage(child: const OnboardingIntroScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.onboardingIntro.path,
        name: AppRoute.onboardingIntro.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const OnboardingIntroScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.disclaimer.path,
        name: AppRoute.disclaimer.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const DisclaimerScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.language.path,
        name: AppRoute.language.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const LanguageScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const HomeScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.scan.path,
        name: AppRoute.scan.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const ScanInputScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.results.path,
        name: AppRoute.results.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const TeaserResultScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.paywall.path,
        name: AppRoute.paywall.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const PaywallScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.premiumReport.path,
        name: AppRoute.premiumReport.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const PremiumReportScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.history.path,
        name: AppRoute.history.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const HistoryScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.settings.path,
        name: AppRoute.settings.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const SettingsScreen(), state: state),
      ),
      GoRoute(
        path: AppRoute.legal.path,
        name: AppRoute.legal.name,
        pageBuilder: (context, state) =>
            buildAppPage(child: const LegalScreen(), state: state),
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
  history('/history'),
  settings('/settings'),
  legal('/settings/legal');

  const AppRoute(this.path);

  final String path;
}
