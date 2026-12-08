import 'dart:ui';

enum AppLanguage { de, en, fa }

extension AppLanguageX on AppLanguage {
  String get code => switch (this) {
    AppLanguage.de => 'de',
    AppLanguage.en => 'en',
    AppLanguage.fa => 'fa',
  };

  /// Wählt den Text in der jeweiligen Sprache.
  String pick({required String de, required String en, required String fa}) =>
      switch (this) {
        AppLanguage.de => de,
        AppLanguage.en => en,
        AppLanguage.fa => fa,
      };
}

AppLanguage appLanguageFromLocale(Locale locale) {
  return appLanguageFromCode(locale.languageCode);
}

AppLanguage appLanguageFromCode(String languageCode) {
  return switch (languageCode.toLowerCase()) {
    'de' => AppLanguage.de,
    'fa' => AppLanguage.fa,
    _ => AppLanguage.en,
  };
}
