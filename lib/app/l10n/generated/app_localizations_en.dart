// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Love Insight Scanner';

  @override
  String get homeTitle => 'Love Insight Scanner';

  @override
  String get homeIntro =>
      'A clean foundation for the relationship insight MVP.';

  @override
  String get homePrimaryCta => 'Scan a new connection';

  @override
  String get homeSettingsCta => 'Open settings';

  @override
  String get placeholderLabel => 'Placeholder route';

  @override
  String get onboardingIntroTitle => 'Relationship clarity, without the noise.';

  @override
  String get onboardingIntroBody =>
      'This is the onboarding foundation for the MVP.';

  @override
  String get disclaimerTitle => 'Entertainment and self-reflection';

  @override
  String get disclaimerBody =>
      'This app is intended for entertainment and self-reflection. It does not replace professional psychological, medical, or legal advice.';

  @override
  String get languageTitle => 'Choose your language';

  @override
  String get languageBody =>
      'German and English are available from the first build.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsBody =>
      'Language switching is wired at app level in this baseline.';

  @override
  String get selectGerman => 'Deutsch';

  @override
  String get selectEnglish => 'English';
}
