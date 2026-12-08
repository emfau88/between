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

  // Bei Schwarm gibt es keine gemeinsame Geschichte und keine Angabe, wer
  // den Kontakt startet. Die Trennungstexte (`projection_bias`) sind hier tabu.
  SubPattern _detectCrush(ScanInput input) {
    final contact = input.contactFrequency;
    final reaction = input.personReaction;
    final clarity = input.signalClarity;
    final blockade = input.blockadeType;

    // Klare Signale, aber die Bremse liegt bei der Nutzerin selbst
    if (clarity == SignalClarity.clearlyPositive &&
        blockade == BlockadeType.selfHesitation) {
      return SubPattern.crush_self_block;
    }

    // Kein erkennbares Echo
    if (reaction == PersonReaction.noReaction ||
        clarity == SignalClarity.nothing) {
      final hardlyAnyContact =
          contact == ContactFrequency.none ||
          blockade == BlockadeType.barelyKnow;
      return hardlyAnyContact
          ? SubPattern.crush_from_afar
          : SubPattern.crush_no_echo;
    }

    // Klar positive Signale, noch nichts ausgesprochen
    if (clarity == SignalClarity.clearlyPositive) {
      return SubPattern.crush_open_signals;
    }

    // Zweideutige oder wechselhafte Signale
    return SubPattern.inconsistent_warmth;
  }

  // Gilt auch für Dating.
  SubPattern _detectTalkingStage(ScanInput input) {
    final initiative = input.contactInitiative;
    final interest = input.interestQuality;
    final consistency = input.contactConsistency;
    final direction = input.talkingStageDirection;

    // „Du trägst es allein“ nur, wenn die Nutzerin das selbst so angibt
    if (initiative == ContactInitiative.mostlyMe &&
        interest != InterestQuality.feelsGenuine) {
      return SubPattern.reactive_interest;
    }
    if (direction == TalkingStageDirection.stagnating) {
      return SubPattern.stalled_momentum;
    }
    if (interest == InterestQuality.feelsGenuine &&
        consistency != null &&
        consistency != ContactConsistency.keepsBreaking) {
      return SubPattern.slow_but_real;
    }
    return SubPattern.inconsistent_warmth;
  }

  SubPattern _detectSituationship(ScanInput input) {
    final clarity = input.situationshipClarity;
    final avoidance = input.commitmentAvoidance;
    final balance = input.emotionalBalance;
    final stayReason = input.stayReason;

    if (avoidance == CommitmentAvoidance.meMore) {
      return SubPattern.own_hesitation;
    }
    if (balance == EmotionalBalance.theyInvestMore) {
      return SubPattern.they_lead;
    }
    if (stayReason == StayReason.fearOfLosingIt) {
      return SubPattern.stay_out_of_fear;
    }
    if (balance == EmotionalBalance.iInvestMore &&
        clarity != SituationshipClarity.bothKnow) {
      return SubPattern.one_sided_investment;
    }
    if (avoidance == CommitmentAvoidance.bothAvoiding) {
      return SubPattern.mutual_avoidance;
    }
    // Übrig bleibt: eher die andere Person weicht aus
    return SubPattern.emotional_openness_no_action;
  }

  SubPattern _detectBreakup(ScanInput input) {
    final emotional = input.breakupEmotionalStand;
    final unresolved = input.breakupUnresolved;
    final direction = input.breakupDirection;
    final initiative = input.breakupInitiative;

    // Weiterkommen, ohne wieder hineingezogen zu werden
    if (emotional == BreakupEmotionalStand.movingOn &&
        direction != BreakupDirection.pullingMeBack) {
      return SubPattern.letting_go;
    }

    // Selbst Schluss gemacht, aber Zweifel danach → mutual_dissolution
    if (initiative == BreakupInitiative.iEndedIt &&
        (emotional == BreakupEmotionalStand.backAndForth ||
            emotional == BreakupEmotionalStand.wantItBack)) {
      return SubPattern.mutual_dissolution;
    }

    // Gegenseitig, aber Zweifel → mutual_dissolution
    if (initiative == BreakupInitiative.mutual &&
        emotional != BreakupEmotionalStand.movingOn) {
      return SubPattern.mutual_dissolution;
    }

    // Verlassen worden, will zurück oder hin und her → abandoned
    if (initiative == BreakupInitiative.theyEndedIt &&
        (emotional == BreakupEmotionalStand.wantItBack ||
            emotional == BreakupEmotionalStand.backAndForth)) {
      return SubPattern.abandoned;
    }

    // Verlassen worden, Gefühle noch da → abandoned
    if (initiative == BreakupInitiative.theyEndedIt &&
        unresolved == BreakupUnresolved.feelingsStillThere) {
      return SubPattern.abandoned;
    }

    // Rest: Das Ende ist innerlich noch nicht abgeschlossen (auch bei
    // „Ich komme weiter“, wenn es die Nutzerin immer wieder hineinzieht).
    return SubPattern.projection_bias;
  }

  SubPattern _detectRelationship(ScanInput input) {
    final conflict = input.conflictStyle;
    final closeness = input.emotionalCloseness;
    final direction = input.relationshipDirection;
    final change = input.relationshipChange;
    final doubt = input.relationshipDoubt;

    // Konflikte eskalieren oder konkrete Spannung bei klarer Distanz
    if (conflict == ConflictStyle.escalatesOrLingers ||
        (change == RelationshipChange.concreteTensions &&
            closeness == EmotionalCloseness.clearlyDistant)) {
      return SubPattern.high_tension_relationship;
    }

    // Einer von beiden hat sich verändert (wer, ist offen)
    if (doubt == RelationshipDoubt.oneHasChanged) {
      return SubPattern.one_changed;
    }

    // Kein Wegdriften, kein Auseinanderleben, keine klare Distanz
    if (direction != null &&
        change != null &&
        closeness != null &&
        direction != RelationshipDirection.slowlyDrifting &&
        change != RelationshipChange.driftedApart &&
        closeness != EmotionalCloseness.clearlyDistant) {
      return SubPattern.stable_with_question;
    }

    // Distanz ist da, aber ihr sprecht Dinge an und arbeitet daran
    if (conflict == ConflictStyle.weAddressIt &&
        direction != RelationshipDirection.slowlyDrifting) {
      return SubPattern.working_through_it;
    }

    // Ausweichen oder langsames Wegdriften
    return SubPattern.silent_drift;
  }

  RelationshipType _normalizedType(RelationshipType? type) {
    if (type == null) return RelationshipType.undefined;
    if (type == RelationshipType.dating) return RelationshipType.talkingStage;
    return type;
  }
}
