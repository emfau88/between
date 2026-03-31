import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/disclaimer_screen.dart';
import '../../features/onboarding/presentation/language_screen.dart';
import '../../features/onboarding/presentation/onboarding_intro_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.home.path,
    routes: [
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
        path: AppRoute.settings.path,
        name: AppRoute.settings.name,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});

enum AppRoute {
  onboardingIntro('/onboarding'),
  disclaimer('/onboarding/disclaimer'),
  language('/onboarding/language'),
  home('/'),
  settings('/settings');

  const AppRoute(this.path);

  final String path;
}
