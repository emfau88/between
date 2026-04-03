import 'text/app_language.dart';
import 'text/deterministic_template_library.dart';
import 'text/sub_pattern.dart';

class SignalProfileValidator {
  const SignalProfileValidator();

  /// Validates that all SubPattern values are covered in all template maps.
  /// Call this once at app startup in debug mode.
  /// Returns a list of missing entries. Empty list = all good.
  List<String> validate() {
    final issues = <String>[];

    final maps = <String, Map<SubPattern, dynamic>>{
      'coreDynamicTemplates':
          DeterministicTemplateLibrary.coreDynamicTemplates,
      'attractionTemplates':
          DeterministicTemplateLibrary.attractionTemplates,
      'frictionTemplates':
          DeterministicTemplateLibrary.frictionTemplates,
      'imbalanceTemplates':
          DeterministicTemplateLibrary.imbalanceTemplates,
      'timingTemplates':
          DeterministicTemplateLibrary.timingTemplates,
      'contradictionTemplates':
          DeterministicTemplateLibrary.contradictionTemplates,
      'guidanceTemplates':
          DeterministicTemplateLibrary.guidanceTemplates,
      'summaryTemplates':
          DeterministicTemplateLibrary.summaryTemplates,
      'teaserTensionTemplates':
          DeterministicTemplateLibrary.teaserTensionTemplates,
      'teaserPotentialTemplates':
          DeterministicTemplateLibrary.teaserPotentialTemplates,
      'teaserLockedHookTemplates':
          DeterministicTemplateLibrary.teaserLockedHookTemplates,
    };

    for (final entry in maps.entries) {
      for (final pattern in SubPattern.values) {
        if (!entry.value.containsKey(pattern)) {
          issues.add('MISSING: ${entry.key} → ${pattern.name}');
        } else {
          final pool = entry.value[pattern] as Map<AppLanguage, List<String>>?;
          if (pool == null) {
            issues.add('NULL pool: ${entry.key} → ${pattern.name}');
            continue;
          }
          for (final lang in AppLanguage.values) {
            if (!pool.containsKey(lang)) {
              issues.add(
                'MISSING language: ${entry.key} → ${pattern.name} → ${lang.name}',
              );
            } else {
              final texts = pool[lang]!;
              if (texts.isEmpty) {
                issues.add(
                  'EMPTY: ${entry.key} → ${pattern.name} → ${lang.name}',
                );
              }
              if (texts.length < 2) {
                issues.add(
                  'ONLY 1 VARIANT: ${entry.key} → ${pattern.name} → ${lang.name}',
                );
              }
            }
          }
        }
      }
    }

    return issues;
  }
}
