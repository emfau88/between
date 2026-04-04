import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import 'signal_profile.dart';
import 'signal_score_band.dart';
import 'text/app_language.dart';
import 'text/deterministic_template_library.dart';
import 'text/safe_interpretation.dart';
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
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.teaserTension(pattern, language);
    return softenStatement(
      templates[_severityVariant(input: input, profile: profile).clamp(0, templates.length - 1)],
      language,
    );
  }

  String potentialLine({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.teaserPotential(pattern, language);
    return softenStatement(
      templates[_futureVariant(profile).clamp(0, templates.length - 1)],
      language,
    );
  }

  String lockedHook({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.teaserLockedHook(pattern, language);
    return softenStatement(
      templates[_severityVariant(input: input, profile: profile).clamp(0, templates.length - 1)],
      language,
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
}
