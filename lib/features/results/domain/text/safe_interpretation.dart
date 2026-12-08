import '../../../scanner/domain/scan_input.dart';
import 'app_language.dart';

/// Macht aus einem Textbaustein den fertigen Text: entschärft harte
/// Aussagen und setzt die Namen ein (`{name}` = andere Person,
/// `{me}` = Nutzerin). Fehlt ein Name, steht eine neutrale Umschreibung da.
String finalizeTemplate(String text, ScanInput input, AppLanguage language) {
  return personalizeTemplate(softenStatement(text, language), input, language);
}

String personalizeTemplate(
  String text,
  ScanInput input,
  AppLanguage language,
) {
  if (!text.contains('{')) return text;
  final other = input.personBName.trim();
  final me = input.personAName.trim();
  return text
      .replaceAll(
        '{name}',
        other.isNotEmpty
            ? other
            : language.pick(
                de: 'die andere Person',
                en: 'the other person',
                fa: 'طرف مقابل',
              ),
      )
      .replaceAll(
        '{me}',
        me.isNotEmpty ? me : language.pick(de: 'du', en: 'you', fa: 'تو'),
      );
}

String softenStatement(String input, AppLanguage language) {
  switch (language) {
    case AppLanguage.de:
      return input
          .replaceAll(
            'Er will keine Beziehung',
            'Sein Verhalten spricht eher gegen verbindliches Interesse',
          )
          .replaceAll(
            'Sie will keine Beziehung',
            'Ihr Verhalten spricht eher gegen verbindliches Interesse',
          )
          .replaceAll('Er will', 'Sein Verhalten spricht eher für')
          .replaceAll('Sie will', 'Ihr Verhalten spricht eher für');
    case AppLanguage.en:
      return input
          .replaceAll(
            "He doesn't want a relationship",
            'His behavior suggests a lower level of commitment',
          )
          .replaceAll(
            "She doesn't want a relationship",
            'Her behavior suggests a lower level of commitment',
          )
          .replaceAll('He wants', 'His behavior suggests')
          .replaceAll('She wants', 'Her behavior suggests');
    case AppLanguage.fa:
      return input;
  }
}
