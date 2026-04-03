import '../../../scanner/domain/breakup_enums.dart';
import '../../../scanner/domain/crush_signal_enums.dart';
import '../../../scanner/domain/relationship_enums.dart';
import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../../../scanner/domain/situationship_enums.dart';
import '../../../scanner/domain/talking_stage_enums.dart';
import 'sub_pattern.dart';

class SubPatternDetector {
  const SubPatternDetector();

  SubPattern detect({
    required ScanInput input,
    required dynamic profile,
  }) {
    switch (_normalizedType(input.relationshipType)) {
      case RelationshipType.crush:
        return _detectCrush(input);
      case RelationshipType.talkingStage:
      case RelationshipType.dating:
        return _detectTalkingStage(input);
      case RelationshipType.situationship:
        return _detectSituationship(input);
      case RelationshipType.breakupEx:
        return _detectBreakup(input);
      case RelationshipType.relationship:
        return _detectRelationship(input);
      case RelationshipType.undefined:
        return SubPattern.generic_misalignment;
    }
  }

  SubPattern _detectCrush(ScanInput input) {
    final consistency = input.contactConsistency;
    final reaction = input.personReaction;
    final initiative = input.contactInitiative;
    final clarity = input.signalClarity;

    if (initiative == ContactInitiative.mostlyMe &&
        consistency == ContactConsistency.comesInWaves) {
      return SubPattern.inconsistent_warmth;
    }
    if (reaction == PersonReaction.noReaction ||
        clarity == SignalClarity.nothing) {
      return SubPattern.inconsistent_warmth;
    }
    if (initiative == ContactInitiative.mostlyMe &&
        reaction == PersonReaction.friendlyNeutral) {
      return SubPattern.reactive_interest;
    }
    if (consistency == ContactConsistency.comesInWaves) {
      return SubPattern.inconsistent_warmth;
    }
    return SubPattern.inconsistent_warmth;
  }

  SubPattern _detectTalkingStage(ScanInput input) {
    final initiative = input.contactInitiative;
    final interest = input.interestQuality;
    final direction = input.talkingStageDirection;

    if (initiative == ContactInitiative.mostlyMe &&
        interest != InterestQuality.feelsGenuine) {
      return SubPattern.reactive_interest;
    }
    if (direction == TalkingStageDirection.stagnating) {
      return SubPattern.reactive_interest;
    }
    if (interest == InterestQuality.hardToRead &&
        initiative == ContactInitiative.roughlyEqual) {
      return SubPattern.inconsistent_warmth;
    }
    return SubPattern.reactive_interest;
  }

  SubPattern _detectSituationship(ScanInput input) {
    final clarity = input.situationshipClarity;
    final avoidance = input.commitmentAvoidance;
    final balance = input.emotionalBalance;

    if (clarity == SituationshipClarity.neverSpoken) {
      return SubPattern.emotional_openness_no_action;
    }
    if (clarity == SituationshipClarity.hintedNotNamed &&
        avoidance == CommitmentAvoidance.themMore) {
      return SubPattern.emotional_openness_no_action;
    }
    if (balance == EmotionalBalance.iInvestMore &&
        clarity != SituationshipClarity.bothKnow) {
      return SubPattern.generic_misalignment;
    }
    return SubPattern.emotional_openness_no_action;
  }

  SubPattern _detectBreakup(ScanInput input) {
    final emotional = input.breakupEmotionalStand;
    final unresolved = input.breakupUnresolved;
    final direction = input.breakupDirection;
    final initiative = input.breakupInitiative;

    // Selbst Schluss gemacht aber Zweifel danach → mutual_dissolution
    if (initiative == BreakupInitiative.iEndedIt &&
        (emotional == BreakupEmotionalStand.backAndForth ||
            emotional == BreakupEmotionalStand.wantItBack)) {
      return SubPattern.mutual_dissolution;
    }

    // Mutual aber Zweifel → mutual_dissolution
    if (initiative == BreakupInitiative.mutual &&
        emotional != BreakupEmotionalStand.movingOn) {
      return SubPattern.mutual_dissolution;
    }

    // Verlassen worden, will zurück → abandoned
    if (initiative == BreakupInitiative.theyEndedIt &&
        (emotional == BreakupEmotionalStand.wantItBack ||
            emotional == BreakupEmotionalStand.backAndForth)) {
      return SubPattern.abandoned;
    }

    // Verlassen worden, ungelöste Gefühle → abandoned
    if (initiative == BreakupInitiative.theyEndedIt &&
        unresolved == BreakupUnresolved.feelingsStillThere) {
      return SubPattern.abandoned;
    }

    // Ungelöste Gefühle ohne klare Initiative-Info → projection_bias
    if (emotional == BreakupEmotionalStand.wantItBack ||
        unresolved == BreakupUnresolved.feelingsStillThere) {
      return SubPattern.projection_bias;
    }

    // Hin- und hergerissen → projection_bias
    if (emotional == BreakupEmotionalStand.backAndForth &&
        direction == BreakupDirection.pullingMeBack) {
      return SubPattern.projection_bias;
    }

    // Konkreter Konflikt → generic_misalignment
    if (unresolved == BreakupUnresolved.concreteConflict) {
      return SubPattern.generic_misalignment;
    }

    return SubPattern.projection_bias;
  }

  SubPattern _detectRelationship(ScanInput input) {
    final conflict = input.conflictStyle;
    final closeness = input.emotionalCloseness;
    final direction = input.relationshipDirection;
    final change = input.relationshipChange;

    // Aktive Spannungen, eskaliert → high_tension_relationship
    if (conflict == ConflictStyle.escalatesOrLingers) {
      return SubPattern.high_tension_relationship;
    }

    // Konkrete Spannungen + emotionale Distanz → high_tension_relationship
    if (change == RelationshipChange.concreteTensions &&
        closeness == EmotionalCloseness.clearlyDistant) {
      return SubPattern.high_tension_relationship;
    }

    // Alles wird vermieden, leise Distanz → silent_drift
    if (conflict == ConflictStyle.weAvoidIt &&
        closeness != EmotionalCloseness.closeAndConnected) {
      return SubPattern.silent_drift;
    }

    // Auseinandergelebt ohne offenen Bruch → silent_drift
    if (change == RelationshipChange.driftedApart &&
        conflict != ConflictStyle.escalatesOrLingers) {
      return SubPattern.silent_drift;
    }

    // Richtung unklar → silent_drift
    if (direction == RelationshipDirection.slowlyDrifting) {
      return SubPattern.silent_drift;
    }

    return SubPattern.silent_drift;
  }

  RelationshipType _normalizedType(RelationshipType? type) {
    if (type == null) return RelationshipType.undefined;
    if (type == RelationshipType.dating) return RelationshipType.talkingStage;
    return type;
  }
}
