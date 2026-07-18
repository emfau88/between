import '../../../scanner/domain/breakup_enums.dart';
import '../../../scanner/domain/crush_signal_enums.dart';
import '../../../scanner/domain/current_concern.dart';
import '../../../scanner/domain/relationship_enums.dart';
import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../../../scanner/domain/situationship_enums.dart';
import '../../../scanner/domain/talking_stage_enums.dart';
import 'dimension_deltas.dart';

/// Gewichtstabellen: Chip-Antworten -> Score-Beiträge.
///
/// Konvention: Hauptdimension einer Frage ±8..14 pro Extrem-Option,
/// Nebendimensionen ±4..6, Mittel-Optionen 0..±4. Nicht beantwortete
/// Fragen tragen nichts bei (Null-Vektor), sodass ein Scan ohne
/// Antworten im Mittelband landet.

DimensionDeltas baselineFor(RelationshipType? type) {
  switch (normalizedRelationshipType(type)) {
    case RelationshipType.crush:
      return const DimensionDeltas(
        attraction: 55,
        emotionalAlignment: 45,
        tension: 40,
        trustFriction: 35,
        futurePull: 50,
        imbalance: 48,
      );
    case RelationshipType.talkingStage:
      return const DimensionDeltas(
        attraction: 54,
        emotionalAlignment: 48,
        tension: 42,
        trustFriction: 38,
        futurePull: 50,
        imbalance: 46,
      );
    case RelationshipType.situationship:
      return const DimensionDeltas(
        attraction: 56,
        emotionalAlignment: 46,
        tension: 50,
        trustFriction: 46,
        futurePull: 46,
        imbalance: 52,
      );
    case RelationshipType.breakupEx:
      return const DimensionDeltas(
        attraction: 48,
        emotionalAlignment: 42,
        tension: 52,
        trustFriction: 50,
        futurePull: 40,
        imbalance: 50,
      );
    case RelationshipType.relationship:
      return const DimensionDeltas(
        attraction: 52,
        emotionalAlignment: 52,
        tension: 44,
        trustFriction: 42,
        futurePull: 52,
        imbalance: 42,
      );
    case RelationshipType.dating:
    case RelationshipType.undefined:
      return const DimensionDeltas(
        attraction: 48,
        emotionalAlignment: 48,
        tension: 45,
        trustFriction: 42,
        futurePull: 48,
        imbalance: 45,
      );
  }
}

DimensionDeltas answerDeltasFor(ScanInput input) {
  switch (normalizedRelationshipType(input.relationshipType)) {
    case RelationshipType.crush:
      return _sum([
        _crushContactFrequency[input.contactFrequency],
        _crushPersonReaction[input.personReaction],
        _crushSignalClarity[input.signalClarity],
        _crushBlockadeType[input.blockadeType],
        _crushSituationDirection[input.situationDirection],
      ]);
    case RelationshipType.talkingStage:
      return _sum([
        _talkingContactInitiative[input.contactInitiative],
        _talkingInterestQuality[input.interestQuality],
        _talkingContactConsistency[input.contactConsistency],
        _talkingBlockade[input.talkingStageBlockade],
        _talkingDirection[input.talkingStageDirection],
      ]);
    case RelationshipType.situationship:
      return _sum([
        _situationshipClarity[input.situationshipClarity],
        _situationshipAvoidance[input.commitmentAvoidance],
        _situationshipBalance[input.emotionalBalance],
        _situationshipStayReason[input.stayReason],
        _situationshipDirection[input.situationshipDirection],
      ]);
    case RelationshipType.breakupEx:
      return _sum([
        _breakupInitiative[input.breakupInitiative],
        _breakupContact[input.breakupContact],
        _breakupUnresolved[input.breakupUnresolved],
        _breakupEmotionalStand[input.breakupEmotionalStand],
        _breakupDirection[input.breakupDirection],
      ]);
    case RelationshipType.relationship:
      return _sum([
        _relationshipChange[input.relationshipChange],
        _relationshipConflictStyle[input.conflictStyle],
        _relationshipCloseness[input.emotionalCloseness],
        _relationshipDoubt[input.relationshipDoubt],
        _relationshipDirection[input.relationshipDirection],
      ]);
    case RelationshipType.dating:
    case RelationshipType.undefined:
      return DimensionDeltas.zero;
  }
}

DimensionDeltas concernNudgeFor(CurrentConcern? concern) {
  switch (concern) {
    case CurrentConcern.trust:
      return const DimensionDeltas(trustFriction: 4);
    case CurrentConcern.mixedSignals:
      return const DimensionDeltas(tension: 3, imbalance: 2);
    case CurrentConcern.futurePotential:
      return const DimensionDeltas(futurePull: 4);
    case CurrentConcern.commitment:
      return const DimensionDeltas(futurePull: 3, trustFriction: 2);
    case CurrentConcern.emotionalDistance:
      return const DimensionDeltas(emotionalAlignment: -4, tension: 2);
    case CurrentConcern.reunion:
      return const DimensionDeltas(futurePull: 3, attraction: 2);
    case CurrentConcern.redFlags:
      return const DimensionDeltas(trustFriction: 4, tension: 2);
    case CurrentConcern.general:
    case null:
      return DimensionDeltas.zero;
  }
}

RelationshipType normalizedRelationshipType(RelationshipType? type) {
  switch (type) {
    case RelationshipType.dating:
      return RelationshipType.talkingStage;
    case null:
      return RelationshipType.undefined;
    case final value:
      return value;
  }
}

DimensionDeltas _sum(List<DimensionDeltas?> deltas) {
  var result = DimensionDeltas.zero;
  for (final delta in deltas) {
    result = result + (delta ?? DimensionDeltas.zero);
  }
  return result;
}

// ─── Crush ───────────────────────────────────────────────────────────────────

const _crushContactFrequency = <ContactFrequency, DimensionDeltas>{
  ContactFrequency.none: DimensionDeltas(
    attraction: -8,
    futurePull: -10,
    tension: 4,
    imbalance: 6,
  ),
  ContactFrequency.occasional: DimensionDeltas(futurePull: 2),
  ContactFrequency.regular: DimensionDeltas(
    attraction: 8,
    emotionalAlignment: 6,
    futurePull: 8,
    imbalance: -4,
  ),
};

const _crushPersonReaction = <PersonReaction, DimensionDeltas>{
  PersonReaction.noReaction: DimensionDeltas(
    attraction: -10,
    emotionalAlignment: -6,
    futurePull: -8,
    imbalance: 8,
  ),
  PersonReaction.friendlyNeutral: DimensionDeltas(
    attraction: 2,
    emotionalAlignment: 2,
  ),
  PersonReaction.noticeablyDifferent: DimensionDeltas(
    attraction: 12,
    emotionalAlignment: 8,
    futurePull: 8,
    tension: 4,
    imbalance: -6,
  ),
};

const _crushSignalClarity = <SignalClarity, DimensionDeltas>{
  SignalClarity.nothing: DimensionDeltas(
    attraction: -8,
    emotionalAlignment: -8,
    futurePull: -6,
    tension: 2,
    imbalance: 8,
  ),
  SignalClarity.ambiguous: DimensionDeltas(tension: 8, imbalance: 4),
  SignalClarity.clearlyPositive: DimensionDeltas(
    attraction: 12,
    emotionalAlignment: 10,
    futurePull: 10,
    tension: -4,
    imbalance: -8,
  ),
};

const _crushBlockadeType = <BlockadeType, DimensionDeltas>{
  BlockadeType.barelyKnow: DimensionDeltas(
    futurePull: -6,
    tension: 2,
    trustFriction: 2,
  ),
  BlockadeType.unclearStanding: DimensionDeltas(
    tension: 8,
    trustFriction: 6,
    imbalance: 4,
  ),
  BlockadeType.selfHesitation: DimensionDeltas(
    tension: 6,
    trustFriction: -4,
    imbalance: 2,
  ),
};

const _crushSituationDirection = <SituationDirection, DimensionDeltas>{
  SituationDirection.notMoving: DimensionDeltas(futurePull: -10, tension: 4),
  SituationDirection.hardToRead: DimensionDeltas(
    tension: 6,
    trustFriction: 4,
    imbalance: 4,
  ),
  SituationDirection.slowlyMoving: DimensionDeltas(
    futurePull: 10,
    emotionalAlignment: 4,
    tension: -2,
  ),
};

// ─── Talking Stage ───────────────────────────────────────────────────────────

const _talkingContactInitiative = <ContactInitiative, DimensionDeltas>{
  ContactInitiative.mostlyMe: DimensionDeltas(
    imbalance: 12,
    tension: 6,
    emotionalAlignment: -4,
  ),
  ContactInitiative.roughlyEqual: DimensionDeltas(
    imbalance: -6,
    emotionalAlignment: 4,
  ),
  ContactInitiative.mostlyThem: DimensionDeltas(imbalance: 6, attraction: 4),
};

const _talkingInterestQuality = <InterestQuality, DimensionDeltas>{
  InterestQuality.reserved: DimensionDeltas(
    attraction: -8,
    emotionalAlignment: -8,
    futurePull: -8,
    trustFriction: 4,
  ),
  InterestQuality.hardToRead: DimensionDeltas(tension: 8, imbalance: 4),
  InterestQuality.feelsGenuine: DimensionDeltas(
    attraction: 10,
    emotionalAlignment: 10,
    futurePull: 8,
    tension: -4,
  ),
};

const _talkingContactConsistency = <ContactConsistency, DimensionDeltas>{
  ContactConsistency.keepsBreaking: DimensionDeltas(
    tension: 8,
    trustFriction: 8,
    futurePull: -8,
    imbalance: 6,
  ),
  ContactConsistency.comesInWaves: DimensionDeltas(tension: 6, imbalance: 4),
  ContactConsistency.stable: DimensionDeltas(
    emotionalAlignment: 8,
    futurePull: 8,
    trustFriction: -6,
  ),
};

const _talkingBlockade = <TalkingStageBlockade, DimensionDeltas>{
  TalkingStageBlockade.tooLittleKnowledge: DimensionDeltas(
    futurePull: -4,
    tension: 2,
  ),
  TalkingStageBlockade.oneKeepsDistance: DimensionDeltas(
    emotionalAlignment: -6,
    trustFriction: 6,
    imbalance: 6,
  ),
  TalkingStageBlockade.unclearIfMutual: DimensionDeltas(
    tension: 6,
    imbalance: 4,
  ),
};

const _talkingDirection = <TalkingStageDirection, DimensionDeltas>{
  TalkingStageDirection.stagnating: DimensionDeltas(futurePull: -10, tension: 4),
  TalkingStageDirection.hardToRead: DimensionDeltas(tension: 6, imbalance: 2),
  TalkingStageDirection.movingForward: DimensionDeltas(
    futurePull: 12,
    emotionalAlignment: 6,
    attraction: 4,
  ),
};

// ─── Situationship ───────────────────────────────────────────────────────────

const _situationshipClarity = <SituationshipClarity, DimensionDeltas>{
  SituationshipClarity.neverSpoken: DimensionDeltas(
    tension: 8,
    trustFriction: 4,
    imbalance: 6,
    emotionalAlignment: -6,
  ),
  SituationshipClarity.hintedNotNamed: DimensionDeltas(tension: 4, imbalance: 2),
  SituationshipClarity.bothKnow: DimensionDeltas(
    emotionalAlignment: 8,
    trustFriction: -6,
    tension: -4,
    futurePull: 4,
  ),
};

const _situationshipAvoidance = <CommitmentAvoidance, DimensionDeltas>{
  CommitmentAvoidance.themMore: DimensionDeltas(
    imbalance: 10,
    trustFriction: 8,
    futurePull: -8,
  ),
  CommitmentAvoidance.bothAvoiding: DimensionDeltas(tension: 6, futurePull: -4),
  CommitmentAvoidance.meMore: DimensionDeltas(
    imbalance: 4,
    tension: 2,
    futurePull: -4,
  ),
};

const _situationshipBalance = <EmotionalBalance, DimensionDeltas>{
  EmotionalBalance.iInvestMore: DimensionDeltas(
    imbalance: 12,
    emotionalAlignment: -6,
    trustFriction: 4,
  ),
  EmotionalBalance.roughlyEqual: DimensionDeltas(
    imbalance: -8,
    emotionalAlignment: 8,
  ),
  EmotionalBalance.theyInvestMore: DimensionDeltas(imbalance: 8, attraction: 4),
};

const _situationshipStayReason = <StayReason, DimensionDeltas>{
  StayReason.connectionFeelsReal: DimensionDeltas(
    attraction: 8,
    emotionalAlignment: 6,
    futurePull: 6,
  ),
  StayReason.fearOfLosingIt: DimensionDeltas(
    tension: 8,
    trustFriction: 6,
    imbalance: 6,
  ),
  StayReason.hopingItSelfResolves: DimensionDeltas(tension: 4, futurePull: -6),
};

const _situationshipDirection = <SituationshipDirection, DimensionDeltas>{
  SituationshipDirection.goingInCircles: DimensionDeltas(
    tension: 8,
    futurePull: -8,
    imbalance: 4,
  ),
  SituationshipDirection.hardToGrasp: DimensionDeltas(tension: 6, imbalance: 2),
  SituationshipDirection.slowlyMoving: DimensionDeltas(
    futurePull: 10,
    emotionalAlignment: 4,
    tension: -4,
  ),
};

// ─── Breakup / Ex ────────────────────────────────────────────────────────────

const _breakupInitiative = <BreakupInitiative, DimensionDeltas>{
  BreakupInitiative.iEndedIt: DimensionDeltas(imbalance: -4, trustFriction: 2),
  BreakupInitiative.mutual: DimensionDeltas(
    tension: -4,
    trustFriction: -4,
    emotionalAlignment: 4,
  ),
  BreakupInitiative.theyEndedIt: DimensionDeltas(imbalance: 8, tension: 4),
};

const _breakupContact = <BreakupContact, DimensionDeltas>{
  BreakupContact.none: DimensionDeltas(
    attraction: -6,
    futurePull: -8,
    tension: -4,
  ),
  BreakupContact.sporadic: DimensionDeltas(tension: 6, imbalance: 4),
  BreakupContact.regular: DimensionDeltas(
    attraction: 8,
    futurePull: 8,
    trustFriction: 4,
  ),
};

const _breakupUnresolved = <BreakupUnresolved, DimensionDeltas>{
  BreakupUnresolved.nothingReally: DimensionDeltas(
    tension: -8,
    trustFriction: -8,
    futurePull: -4,
    emotionalAlignment: 4,
  ),
  BreakupUnresolved.feelingsStillThere: DimensionDeltas(
    attraction: 8,
    tension: 6,
    futurePull: 6,
    imbalance: 4,
  ),
  BreakupUnresolved.concreteConflict: DimensionDeltas(
    trustFriction: 12,
    tension: 8,
    emotionalAlignment: -6,
  ),
};

const _breakupEmotionalStand = <BreakupEmotionalStand, DimensionDeltas>{
  BreakupEmotionalStand.movingOn: DimensionDeltas(
    futurePull: -10,
    tension: -6,
    attraction: -6,
    emotionalAlignment: 6,
  ),
  BreakupEmotionalStand.backAndForth: DimensionDeltas(
    tension: 8,
    imbalance: 6,
    futurePull: 4,
  ),
  BreakupEmotionalStand.wantItBack: DimensionDeltas(
    attraction: 10,
    futurePull: 10,
    imbalance: 8,
    tension: 4,
  ),
};

const _breakupDirection = <BreakupDirection, DimensionDeltas>{
  BreakupDirection.becomingClearer: DimensionDeltas(
    emotionalAlignment: 8,
    tension: -6,
    trustFriction: -4,
  ),
  BreakupDirection.staysUnclear: DimensionDeltas(tension: 6, imbalance: 4),
  BreakupDirection.pullingMeBack: DimensionDeltas(
    attraction: 8,
    tension: 8,
    futurePull: 8,
    trustFriction: 4,
  ),
};

// ─── Relationship ────────────────────────────────────────────────────────────

const _relationshipChange = <RelationshipChange, DimensionDeltas>{
  RelationshipChange.stable: DimensionDeltas(
    emotionalAlignment: 8,
    trustFriction: -6,
    tension: -6,
    futurePull: 6,
  ),
  RelationshipChange.driftedApart: DimensionDeltas(
    emotionalAlignment: -10,
    futurePull: -8,
    tension: 4,
    imbalance: 4,
  ),
  RelationshipChange.concreteTensions: DimensionDeltas(
    tension: 12,
    trustFriction: 10,
    emotionalAlignment: -4,
  ),
};

const _relationshipConflictStyle = <ConflictStyle, DimensionDeltas>{
  ConflictStyle.weAddressIt: DimensionDeltas(
    emotionalAlignment: 8,
    trustFriction: -8,
    tension: -6,
  ),
  ConflictStyle.weAvoidIt: DimensionDeltas(
    tension: 6,
    trustFriction: 6,
    emotionalAlignment: -6,
    imbalance: 4,
  ),
  ConflictStyle.escalatesOrLingers: DimensionDeltas(
    tension: 14,
    trustFriction: 12,
    emotionalAlignment: -6,
  ),
};

const _relationshipCloseness = <EmotionalCloseness, DimensionDeltas>{
  EmotionalCloseness.closeAndConnected: DimensionDeltas(
    attraction: 10,
    emotionalAlignment: 10,
    futurePull: 6,
  ),
  EmotionalCloseness.fluctuating: DimensionDeltas(tension: 6, imbalance: 4),
  EmotionalCloseness.clearlyDistant: DimensionDeltas(
    attraction: -8,
    emotionalAlignment: -12,
    futurePull: -8,
    imbalance: 6,
  ),
};

const _relationshipDoubt = <RelationshipDoubt, DimensionDeltas>{
  RelationshipDoubt.sameDirection: DimensionDeltas(
    futurePull: 10,
    emotionalAlignment: 6,
  ),
  RelationshipDoubt.oneHasChanged: DimensionDeltas(
    imbalance: 10,
    emotionalAlignment: -6,
    futurePull: -6,
  ),
  RelationshipDoubt.foundationHolding: DimensionDeltas(
    futurePull: 6,
    trustFriction: -4,
  ),
};

const _relationshipDirection = <RelationshipDirection, DimensionDeltas>{
  RelationshipDirection.workingOnIt: DimensionDeltas(
    futurePull: 10,
    emotionalAlignment: 6,
    tension: -4,
  ),
  RelationshipDirection.hardToRead: DimensionDeltas(tension: 6, imbalance: 4),
  RelationshipDirection.slowlyDrifting: DimensionDeltas(
    futurePull: -12,
    emotionalAlignment: -8,
    tension: 4,
    imbalance: 6,
  ),
};
