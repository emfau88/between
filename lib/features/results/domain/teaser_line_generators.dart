import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import 'signal_profile.dart';
import 'signal_score_band.dart';
import 'text/app_language.dart';
import 'text/deterministic_template_library.dart';
import 'text/safe_interpretation.dart';
import 'text/sub_pattern.dart';
import 'text/sub_pattern_detector.dart';

class TeaserLineGenerators {
  const TeaserLineGenerators({
    SubPatternDetector detector = const SubPatternDetector(),
  }) : _detector = detector;

  final SubPatternDetector _detector;

  String tensionLine({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    return _select(
      templates: DeterministicTemplateLibrary.teaserTensionTemplates,
      pattern: _detector.detect(input: input, profile: profile),
      language: language,
      variant: _severityVariant(input: input, profile: profile),
    );
  }

  String potentialLine({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    return _select(
      templates: DeterministicTemplateLibrary.teaserPotentialTemplates,
      pattern: _detector.detect(input: input, profile: profile),
      language: language,
      variant: _futureVariant(profile),
    );
  }

  String lockedHook({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    return _select(
      templates: DeterministicTemplateLibrary.teaserLockedHookTemplates,
      pattern: _detector.detect(input: input, profile: profile),
      language: language,
      variant: _severityVariant(input: input, profile: profile),
    );
  }

  int _severityVariant({
    required ScanInput input,
    required SignalProfile profile,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    switch (relationshipType) {
      case RelationshipType.crush:
      case RelationshipType.talkingStage:
      case RelationshipType.situationship:
        return profile.imbalanceBand.index >= SignalScoreBand.active.index ? 0 : 1;
      case RelationshipType.breakupEx:
      case RelationshipType.relationship:
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return profile.tensionBand.index >= SignalScoreBand.active.index ? 0 : 1;
    }
  }

  int _futureVariant(SignalProfile profile) {
    return profile.futurePullBand.index >= SignalScoreBand.active.index ? 0 : 1;
  }

  RelationshipType _normalizedType(RelationshipType? relationshipType) {
    switch (relationshipType) {
      case RelationshipType.dating:
        return RelationshipType.talkingStage;
      case null:
        return RelationshipType.undefined;
      case final type:
        return type;
    }
  }

  String _select({
    required Map<SubPattern, Map<AppLanguage, List<String>>> templates,
    required SubPattern pattern,
    required AppLanguage language,
    required int variant,
  }) {
    final languageTemplates = templates[pattern]![language]!;
    final clamped = variant.clamp(0, languageTemplates.length - 1);
    return softenStatement(languageTemplates[clamped], language);
  }
}
