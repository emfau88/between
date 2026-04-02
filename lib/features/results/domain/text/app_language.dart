import 'dart:ui';

enum AppLanguage { de, en }

extension AppLanguageX on AppLanguage {
  String get code => switch (this) {
    AppLanguage.de => 'de',
    AppLanguage.en => 'en',
  };
}

AppLanguage appLanguageFromLocale(Locale locale) {
  return locale.languageCode.toLowerCase() == 'de'
      ? AppLanguage.de
      : AppLanguage.en;
}

AppLanguage appLanguageFromCode(String languageCode) {
  return languageCode.toLowerCase() == 'de' ? AppLanguage.de : AppLanguage.en;
}
