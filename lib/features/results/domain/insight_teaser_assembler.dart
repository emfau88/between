import 'dart:ui';

import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import 'generator_version.dart';
import 'insight_teaser.dart';
import 'locked_teaser_items_generator.dart';
import 'signal_profile.dart';
import 'teaser_line_generators.dart';
import 'text/app_language.dart';
import 'text/deterministic_template_library.dart';

class InsightTeaserAssembler {
  const InsightTeaserAssembler(this._lineGenerators, this._lockedItemsGenerator);

  final TeaserLineGenerators _lineGenerators;
  final LockedTeaserItemsGenerator _lockedItemsGenerator;

  InsightTeaser assemble({
    required Locale locale,
    required ScanInput input,
    required SignalProfile profile,
  }) {
    final language = appLanguageFromLocale(locale);
    final headlineTemplates = _headlineTemplates(
      relationshipType: input.relationshipType,
      language: language,
    );
    final variantIndex = _variantIndex(
      profile.seed,
      input.personAName,
      input.personBName,
    );

    return InsightTeaser(
      generatorVersion: insightGeneratorVersion,
      headline: headlineTemplates[variantIndex % headlineTemplates.length],
      tensionLine: _lineGenerators.tensionLine(
        input: input,
        profile: profile,
        language: language,
      ),
      potentialLine: _lineGenerators.potentialLine(
        input: input,
        profile: profile,
        language: language,
      ),
      lockedHook: _lineGenerators.lockedHook(
        input: input,
        profile: profile,
        language: language,
      ),
      lockedItems: _lockedItemsGenerator.generate(
        profile: profile,
        language: language,
        relationshipType: input.relationshipType ?? RelationshipType.undefined,
      ),
    );
  }

  int _variantIndex(int seed, String personAName, String personBName) {
    return seed + personAName.length + (personBName.length * 3);
  }

  List<String> _headlineTemplates({
    required RelationshipType? relationshipType,
    required AppLanguage language,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return DeterministicTemplateLibrary.crushTeaserHeadlines[language]!;
      case RelationshipType.breakupEx:
        return DeterministicTemplateLibrary.breakupTeaserHeadlines[language]!;
      case RelationshipType.dating:
      case RelationshipType.talkingStage:
      case RelationshipType.situationship:
      case RelationshipType.relationship:
      case RelationshipType.undefined:
      case null:
        return DeterministicTemplateLibrary.teaserHeadlines[language]!;
    }
  }
}
