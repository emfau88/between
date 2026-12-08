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
    final templates = DeterministicTemplateLibrary.teaserTension(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );
    return finalizeTemplate(
      templates[bandVariantIndex(severityBand(input: input, profile: profile), templates.length)],
      input,
      language,
    );
  }

  String potentialLine({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.teaserPotential(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );
    return finalizeTemplate(
      templates[bandVariantIndex(profile.futurePullBand, templates.length)],
      input,
      language,
    );
  }

  String lockedHook({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.teaserLockedHook(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );
    return finalizeTemplate(
      templates[bandVariantIndex(severityBand(input: input, profile: profile), templates.length)],
      input,
      language,
    );
  }

  /// Severity-Dimension pro Beziehungstyp: In frühen/unklaren Konstellationen
  /// trägt die Schieflage die Spannung, in etablierten die Tension selbst.
  SignalScoreBand severityBand({
    required ScanInput input,
    required SignalProfile profile,
  }) {
    switch (_normalizedType(input.relationshipType)) {
      case RelationshipType.crush:
      case RelationshipType.talkingStage:
      case RelationshipType.situationship:
        return profile.imbalanceBand;
      case RelationshipType.breakupEx:
      case RelationshipType.relationship:
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return profile.tensionBand;
    }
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
