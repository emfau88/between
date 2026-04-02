import 'app_language.dart';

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
          .replaceAll('Er will', 'Sein Verhalten spricht eher fuer')
          .replaceAll('Sie will', 'Ihr Verhalten spricht eher fuer');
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
  }
}
