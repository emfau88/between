import 'dart:ui';

import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import 'generator_version.dart';
import 'insight_teaser.dart';
import 'locked_teaser_items_generator.dart';
import 'signal_profile.dart';
import 'signal_score_band.dart';
import 'teaser_line_generators.dart';
import 'text/app_language.dart';
import 'text/deterministic_template_library.dart';
import 'text/sub_pattern_detector.dart';
import 'text/template_keys.dart';
import 'text/template_repository.dart';

class InsightTeaserAssembler {
  const InsightTeaserAssembler(
    this._lineGenerators,
    this._lockedItemsGenerator, {
    SubPatternDetector detector = const SubPatternDetector(),
  }) : _detector = detector;

  final TeaserLineGenerators _lineGenerators;
  final LockedTeaserItemsGenerator _lockedItemsGenerator;
  final SubPatternDetector _detector;

  InsightTeaser assemble({
    required Locale locale,
    required ScanInput input,
    required SignalProfile profile,
  }) {
    final language = appLanguageFromLocale(locale);
    final headlineTemplates = _headlineTemplates(
      input: input,
      profile: profile,
      language: language,
    );
    final headlineIndex = bandVariantIndex(
      _lineGenerators.severityBand(input: input, profile: profile),
      headlineTemplates.length,
    );

    return InsightTeaser(
      generatorVersion: insightGeneratorVersion,
      headline: headlineTemplates[headlineIndex],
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

  List<String> _headlineTemplates({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final patternKey = '${TemplateKeys.teaserHeadlinePrefix}${pattern.name}';
    if (TemplateRepository.instance.has(patternKey, language)) {
      return TemplateRepository.instance.get(patternKey, language);
    }

    return _fallbackHeadlines(
      relationshipType: input.relationshipType,
      language: language,
    );
  }

  List<String> _fallbackHeadlines({
    required RelationshipType? relationshipType,
    required AppLanguage language,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return DeterministicTemplateLibrary.crushHeadlines(language);
      case RelationshipType.breakupEx:
        return DeterministicTemplateLibrary.breakupHeadlines(language);
      case RelationshipType.dating:
      case RelationshipType.talkingStage:
      case RelationshipType.situationship:
      case RelationshipType.relationship:
      case RelationshipType.undefined:
      case null:
        return DeterministicTemplateLibrary.headlines(language);
    }
  }
}
