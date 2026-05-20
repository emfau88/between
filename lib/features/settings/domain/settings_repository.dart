import 'package:flutter/widgets.dart';

import 'app_disclaimer.dart';

abstract interface class SettingsRepository {
  AppDisclaimer loadDisclaimer();

  Future<void> acceptCurrentDisclaimer();

  Future<void> resetOnboardingForTesting();

  bool loadOnboardingCompleted();

  Future<void> saveOnboardingCompleted(bool completed);

  Locale? loadPreferredLocale();

  Future<void> savePreferredLocale(Locale locale);

  bool loadPremiumAccess();

  Future<void> savePremiumAccess(bool hasPremiumAccess);

  String? loadUserName();

  Future<void> saveUserName(String name);
}
