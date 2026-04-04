import 'text/app_language.dart';
import 'text/deterministic_template_library.dart';
import 'text/sub_pattern.dart';

class SignalProfileValidator {
  const SignalProfileValidator();

  List<String> validate() {
    final issues = <String>[];

    final mapNames = [
      'coreDynamic',
      'attraction',
      'friction',
      'imbalance',
      'timing',
      'contradiction',
      'guidance',
      'summary',
      'teaserTension',
      'teaserPotential',
      'teaserLockedHook',
    ];

    for (final mapName in mapNames) {
      for (final pattern in SubPattern.values) {
        for (final lang in AppLanguage.values) {
          try {
            final texts = DeterministicTemplateLibrary.getForPattern(
              mapName,
              pattern,
              lang,
            );
            if (texts.isEmpty) {
              issues.add('EMPTY: $mapName → ${pattern.name} → ${lang.name}');
            } else if (texts.length < 2) {
              issues.add(
                'ONLY 1 VARIANT: $mapName → ${pattern.name} → ${lang.name}',
              );
            }
          } catch (e) {
            issues.add(
              'MISSING: $mapName → ${pattern.name} → ${lang.name} ($e)',
            );
          }
        }
      }
    }

    final headlineKeys = [
      'teaserHeadlines',
      'crushTeaserHeadlines',
      'breakupTeaserHeadlines',
    ];

    for (final key in headlineKeys) {
      for (final lang in AppLanguage.values) {
        try {
          final texts = DeterministicTemplateLibrary.headlines(lang);
          if (texts.isEmpty) {
            issues.add('EMPTY: $key → ${lang.name}');
          }
        } catch (e) {
          issues.add('MISSING: $key → ${lang.name} ($e)');
        }
      }
    }

    return issues;
  }
}
