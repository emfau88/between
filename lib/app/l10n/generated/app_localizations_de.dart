// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Love Insight Scanner';

  @override
  String get homeTitle => 'Love Insight Scanner';

  @override
  String get homeIntro =>
      'Ein sauberes Fundament fuer die Relationship-Insight-MVP.';

  @override
  String get homePrimaryCta => 'Neue Verbindung scannen';

  @override
  String get homeSettingsCta => 'Einstellungen oeffnen';

  @override
  String get placeholderLabel => 'Platzhalter-Route';

  @override
  String get onboardingIntroTitle =>
      'Beziehungsklarheit ohne unnoetigen Ballast.';

  @override
  String get onboardingIntroBody =>
      'Das ist das Onboarding-Fundament fuer die MVP.';

  @override
  String get disclaimerTitle => 'Unterhaltung und Selbstreflexion';

  @override
  String get disclaimerBody =>
      'Diese App dient der Unterhaltung und Selbstreflexion. Sie ersetzt keine professionelle psychologische, medizinische oder rechtliche Beratung.';

  @override
  String get languageTitle => 'Sprache waehlen';

  @override
  String get languageBody =>
      'Deutsch und Englisch sind ab dem ersten Build verfuegbar.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsBody =>
      'Die Sprachumschaltung ist in diesem Grundgeruest auf App-Ebene verbunden.';

  @override
  String get selectGerman => 'Deutsch';

  @override
  String get selectEnglish => 'English';
}
