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

  // CRUSH
  // Primäre Frage: Ist das Verhalten konsistent oder unlesbar?
  SubPattern _detectCrush(ScanInput input) {
    final consistency = input.contactConsistency;
    final reaction = input.personReaction;
    final initiative = input.contactInitiative;
    final clarity = input.signalClarity;

    // Unklare/wechselhafte Signale → inconsistent_warmth
    if (consistency == ContactConsistency.keepsBreaking ||
        reaction == PersonReaction.friendlyNeutral &&
            clarity == SignalClarity.nothing) {
      return SubPattern.inconsistent_warmth;
    }

    // Klare Einbahnstraße: User treibt alles → reactive_interest
    if (initiative == ContactInitiative.mostlyMe &&
        (reaction == PersonReaction.noReaction ||
            reaction == PersonReaction.friendlyNeutral)) {
      return SubPattern.reactive_interest;
    }

    // Wellenförmiger Kontakt, aber was kommt ist echt → inconsistent_warmth
    if (consistency == ContactConsistency.comesInWaves) {
      return SubPattern.inconsistent_warmth;
    }

    // Fallback: wenig Kontakt, unklar → inconsistent_warmth
    return SubPattern.inconsistent_warmth;
  }

  // TALKING STAGE
  // Primäre Frage: Wer treibt an, und wie klar ist das Interesse?
  SubPattern _detectTalkingStage(ScanInput input) {
    final initiative = input.contactInitiative;
    final interest = input.interestQuality;
    final direction = input.talkingStageDirection;

    // Eine Seite schiebt alles → reactive_interest
    if (initiative == ContactInitiative.mostlyMe &&
        interest != InterestQuality.feelsGenuine) {
      return SubPattern.reactive_interest;
    }

    // Beide bewegen sich kaum / stagniert → reactive_interest
    if (direction == TalkingStageDirection.stagnating) {
      return SubPattern.reactive_interest;
    }

    // Interesse unklar trotz Kontakt → inconsistent_warmth
    if (interest == InterestQuality.hardToRead &&
        initiative == ContactInitiative.roughlyEqual) {
      return SubPattern.inconsistent_warmth;
    }

    // Fallback
    return SubPattern.reactive_interest;
  }

  // SITUATIONSHIP
  // Primäre Frage: Gibt es Klarheit, und wer trägt die Unsicherheit?
  SubPattern _detectSituationship(ScanInput input) {
    final clarity = input.situationshipClarity;
    final avoidance = input.commitmentAvoidance;
    final balance = input.emotionalBalance;

    // Niemand hat je etwas benannt → emotional_openness_no_action
    if (clarity == SituationshipClarity.neverSpoken) {
      return SubPattern.emotional_openness_no_action;
    }

    // Angedeutet aber nie ausgesprochen, eine Seite weicht aus → emotional_openness_no_action
    if (clarity == SituationshipClarity.hintedNotNamed &&
        avoidance == CommitmentAvoidance.themMore) {
      return SubPattern.emotional_openness_no_action;
    }

    // User investiert mehr emotional → generic_misalignment
    if (balance == EmotionalBalance.iInvestMore &&
        clarity != SituationshipClarity.bothKnow) {
      return SubPattern.generic_misalignment;
    }

    // Fallback
    return SubPattern.emotional_openness_no_action;
  }

  // BREAKUP
  // Primäre Frage: Was hält den User fest — Person oder offenes Ende?
  SubPattern _detectBreakup(ScanInput input) {
    final emotional = input.breakupEmotionalStand;
    final unresolved = input.breakupUnresolved;
    final direction = input.breakupDirection;

    // Will es zurück, ungelöste Gefühle → projection_bias
    if (emotional == BreakupEmotionalStand.wantItBack ||
        unresolved == BreakupUnresolved.feelingsStillThere) {
      return SubPattern.projection_bias;
    }

    // Hin- und hergerissen, zieht ihn/sie zurück → projection_bias
    if (emotional == BreakupEmotionalStand.backAndForth &&
        direction == BreakupDirection.pullingMeBack) {
      return SubPattern.projection_bias;
    }

    // Konkreter ungelöster Konflikt → generic_misalignment
    if (unresolved == BreakupUnresolved.concreteConflict) {
      return SubPattern.generic_misalignment;
    }

    // Fallback
    return SubPattern.projection_bias;
  }

  // RELATIONSHIP
  // Primäre Frage: Driftet die Beziehung still oder gibt es aktive Spannung?
  SubPattern _detectRelationship(ScanInput input) {
    final conflict = input.conflictStyle;
    final closeness = input.emotionalCloseness;
    final direction = input.relationshipDirection;
    final change = input.relationshipChange;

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

    // Aktive Spannungen, eskaliert → generic_misalignment
    if (conflict == ConflictStyle.escalatesOrLingers) {
      return SubPattern.generic_misalignment;
    }

    // Richtung unklar, aber kein offener Konflikt → silent_drift
    if (direction == RelationshipDirection.slowlyDrifting) {
      return SubPattern.silent_drift;
    }

    // Fallback
    return SubPattern.silent_drift;
  }

  RelationshipType _normalizedType(RelationshipType? type) {
    if (type == null) return RelationshipType.undefined;
    if (type == RelationshipType.dating) return RelationshipType.talkingStage;
    return type;
  }
}
