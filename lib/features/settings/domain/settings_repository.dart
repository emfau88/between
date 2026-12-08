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

  /// Bezahlte, noch nicht eingelöste Einzel-Reports.
  int loadUnlockCredits();

  Future<void> saveUnlockCredits(int credits);

  /// Kauf-Tokens, die bereits gutgeschrieben wurden (verhindert doppelte
  /// Gutschrift, wenn der Store einen Kauf erneut meldet).
  List<String> loadProcessedPurchaseTokens();

  Future<void> saveProcessedPurchaseTokens(List<String> tokens);

  String? loadUserName();

  Future<void> saveUserName(String name);

  bool loadReviewPrompted();

  Future<void> saveReviewPrompted(bool prompted);

  int loadCompletedScanCount();

  Future<void> saveCompletedScanCount(int count);

  bool loadNotificationsOptIn();

  Future<void> saveNotificationsOptIn(bool optIn);
}
