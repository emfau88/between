import 'package:flutter/widgets.dart';

import '../domain/app_disclaimer.dart';
import '../domain/settings_repository.dart';
import 'settings_local_storage.dart';

class SharedPreferencesSettingsRepository implements SettingsRepository {
  SharedPreferencesSettingsRepository({required SettingsLocalStorage storage})
    : _storage = storage;

  final SettingsLocalStorage _storage;

  @override
  Future<void> acceptCurrentDisclaimer() {
    return _storage.saveDisclaimer(AppDisclaimer.acceptedNow());
  }

  @override
  AppDisclaimer loadDisclaimer() {
    return _storage.loadDisclaimer();
  }

  @override
  Future<void> resetOnboardingForTesting() {
    return _storage.resetOnboardingForTesting();
  }

  @override
  bool loadOnboardingCompleted() {
    return _storage.loadOnboardingCompleted();
  }

  @override
  Locale? loadPreferredLocale() {
    final languageCode = _storage.loadPreferredLocaleLanguageCode();

    if (languageCode == null || languageCode.isEmpty) {
      return null;
    }

    return Locale(languageCode);
  }

  @override
  bool loadPremiumAccess() {
    return _storage.loadPremiumAccess();
  }

  @override
  Future<void> saveOnboardingCompleted(bool completed) {
    return _storage.saveOnboardingCompleted(completed);
  }

  @override
  Future<void> savePreferredLocale(Locale locale) {
    return _storage.savePreferredLocaleLanguageCode(locale.languageCode);
  }

  @override
  Future<void> savePremiumAccess(bool hasPremiumAccess) {
    return _storage.savePremiumAccess(hasPremiumAccess);
  }

  @override
  int loadUnlockCredits() {
    return _storage.loadUnlockCredits();
  }

  @override
  Future<void> saveUnlockCredits(int credits) {
    return _storage.saveUnlockCredits(credits);
  }

  @override
  List<String> loadProcessedPurchaseTokens() {
    return _storage.loadProcessedPurchaseTokens();
  }

  @override
  Future<void> saveProcessedPurchaseTokens(List<String> tokens) {
    return _storage.saveProcessedPurchaseTokens(tokens);
  }

  @override
  String? loadUserName() {
    return _storage.loadUserName();
  }

  @override
  Future<void> saveUserName(String name) {
    return _storage.saveUserName(name);
  }

  @override
  bool loadReviewPrompted() {
    return _storage.loadReviewPrompted();
  }

  @override
  Future<void> saveReviewPrompted(bool prompted) {
    return _storage.saveReviewPrompted(prompted);
  }

  @override
  int loadCompletedScanCount() {
    return _storage.loadCompletedScanCount();
  }

  @override
  Future<void> saveCompletedScanCount(int count) {
    return _storage.saveCompletedScanCount(count);
  }

  @override
  bool loadNotificationsOptIn() {
    return _storage.loadNotificationsOptIn();
  }

  @override
  Future<void> saveNotificationsOptIn(bool optIn) {
    return _storage.saveNotificationsOptIn(optIn);
  }
}
