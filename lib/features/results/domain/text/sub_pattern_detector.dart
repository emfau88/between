import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import 'sub_pattern.dart';

class SubPatternDetector {
  const SubPatternDetector();

  SubPattern detect({
    required ScanInput input,
    required SignalProfile profile,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);

    switch (relationshipType) {
      case RelationshipType.crush:
        return SubPattern.inconsistent_warmth;
      case RelationshipType.talkingStage:
        return SubPattern.reactive_interest;
      case RelationshipType.situationship:
        return SubPattern.emotional_openness_no_action;
      case RelationshipType.breakupEx:
        return SubPattern.projection_bias;
      case RelationshipType.relationship:
        return SubPattern.silent_drift;
      case RelationshipType.undefined:
      case RelationshipType.dating:
        final dominantBand = [
          profile.tensionBand,
          profile.trustFrictionBand,
          profile.imbalanceBand,
        ].where((band) => band.index >= SignalScoreBand.active.index);

        return dominantBand.isNotEmpty
            ? SubPattern.generic_misalignment
            : SubPattern.reactive_interest;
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
