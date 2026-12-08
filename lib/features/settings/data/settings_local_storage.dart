import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_disclaimer.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'SharedPreferences must be overridden at app start.',
  );
});

final settingsLocalStorageProvider = Provider<SettingsLocalStorage>((ref) {
  final sharedPreferences = ref.watch(sharedPreferencesProvider);
  return SettingsLocalStorage(sharedPreferences);
});

class SettingsLocalStorage {
  SettingsLocalStorage(this._sharedPreferences);

  static const _disclaimerAcceptedKey = 'settings.disclaimer.accepted';
  static const _disclaimerAcceptedAtKey = 'settings.disclaimer.accepted_at';
  static const _disclaimerVersionKey = 'settings.disclaimer.version';
  static const _onboardingCompletedKey = 'settings.onboarding.completed';
  static const _localeLanguageCodeKey = 'settings.locale.language_code';
  static const _premiumAccessKey = 'settings.billing.premium_access';
  static const _unlockCreditsKey = 'settings.billing.unlock_credits';
  static const _processedPurchaseTokensKey =
      'settings.billing.processed_purchase_tokens';
  static const _userNameKey = 'settings.user.name';
  static const _reviewPromptedKey = 'settings.review.prompted';
  static const _completedScanCountKey = 'settings.review.completed_scans';
  static const _notificationsOptInKey = 'settings.notifications.opt_in';

  final SharedPreferences _sharedPreferences;

  AppDisclaimer loadDisclaimer() {
    final accepted =
        _sharedPreferences.getBool(_disclaimerAcceptedKey) ?? false;
    final version =
        _sharedPreferences.getString(_disclaimerVersionKey) ??
        AppDisclaimer.currentVersion;
    final acceptedAtIso8601 = _sharedPreferences.getString(
      _disclaimerAcceptedAtKey,
    );

    return AppDisclaimer(
      version: version,
      accepted: accepted,
      acceptedAtIso8601: acceptedAtIso8601,
    );
  }

  Future<void> saveDisclaimer(AppDisclaimer disclaimer) async {
    await _sharedPreferences.setBool(
      _disclaimerAcceptedKey,
      disclaimer.accepted,
    );
    await _sharedPreferences.setString(
      _disclaimerVersionKey,
      disclaimer.version,
    );

    if (disclaimer.acceptedAtIso8601 == null) {
      await _sharedPreferences.remove(_disclaimerAcceptedAtKey);
      return;
    }

    await _sharedPreferences.setString(
      _disclaimerAcceptedAtKey,
      disclaimer.acceptedAtIso8601!,
    );
  }

  Future<void> resetOnboardingForTesting() async {
    await _sharedPreferences.setBool(_disclaimerAcceptedKey, false);
    await _sharedPreferences.remove(_disclaimerAcceptedAtKey);
    await _sharedPreferences.setBool(_onboardingCompletedKey, false);
  }

  bool loadOnboardingCompleted() {
    return _sharedPreferences.getBool(_onboardingCompletedKey) ?? false;
  }

  Future<void> saveOnboardingCompleted(bool completed) {
    return _sharedPreferences.setBool(_onboardingCompletedKey, completed);
  }

  String? loadPreferredLocaleLanguageCode() {
    return _sharedPreferences.getString(_localeLanguageCodeKey);
  }

  Future<void> savePreferredLocaleLanguageCode(String languageCode) {
    return _sharedPreferences.setString(_localeLanguageCodeKey, languageCode);
  }

  bool loadPremiumAccess() {
    return _sharedPreferences.getBool(_premiumAccessKey) ?? false;
  }

  Future<void> savePremiumAccess(bool hasPremiumAccess) {
    return _sharedPreferences.setBool(_premiumAccessKey, hasPremiumAccess);
  }

  int loadUnlockCredits() {
    return _sharedPreferences.getInt(_unlockCreditsKey) ?? 0;
  }

  Future<void> saveUnlockCredits(int credits) {
    return _sharedPreferences.setInt(_unlockCreditsKey, credits);
  }

  List<String> loadProcessedPurchaseTokens() {
    return _sharedPreferences.getStringList(_processedPurchaseTokensKey) ??
        const [];
  }

  Future<void> saveProcessedPurchaseTokens(List<String> tokens) {
    return _sharedPreferences.setStringList(
      _processedPurchaseTokensKey,
      tokens,
    );
  }

  String? loadUserName() {
    return _sharedPreferences.getString(_userNameKey);
  }

  Future<void> saveUserName(String name) {
    return _sharedPreferences.setString(_userNameKey, name);
  }

  bool loadReviewPrompted() {
    return _sharedPreferences.getBool(_reviewPromptedKey) ?? false;
  }

  Future<void> saveReviewPrompted(bool prompted) {
    return _sharedPreferences.setBool(_reviewPromptedKey, prompted);
  }

  int loadCompletedScanCount() {
    return _sharedPreferences.getInt(_completedScanCountKey) ?? 0;
  }

  Future<void> saveCompletedScanCount(int count) {
    return _sharedPreferences.setInt(_completedScanCountKey, count);
  }

  bool loadNotificationsOptIn() {
    return _sharedPreferences.getBool(_notificationsOptInKey) ?? false;
  }

  Future<void> saveNotificationsOptIn(bool optIn) {
    return _sharedPreferences.setBool(_notificationsOptInKey, optIn);
  }
}
