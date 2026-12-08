import 'app_language.dart';

enum TargetGender { male, female, neutral }

String getTargetLabel(TargetGender gender, AppLanguage language) {
  switch (language) {
    case AppLanguage.de:
      return switch (gender) {
        TargetGender.male => 'er',
        TargetGender.female => 'sie',
        TargetGender.neutral => 'die Person',
      };
    case AppLanguage.en:
      return switch (gender) {
        TargetGender.male => 'he',
        TargetGender.female => 'she',
        TargetGender.neutral => 'the person',
      };
    case AppLanguage.fa:
      return switch (gender) {
        TargetGender.male => 'او',
        TargetGender.female => 'او',
        TargetGender.neutral => 'طرف مقابل',
      };
  }
}
