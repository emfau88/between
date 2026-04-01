import '../../../app/l10n/app_localizations.dart';
import '../domain/breakup_enums.dart';
import '../domain/crush_signal_enums.dart';
import '../domain/current_concern.dart';
import '../domain/relationship_enums.dart';
import '../domain/relationship_type.dart';
import '../domain/situationship_enums.dart';
import '../domain/talking_stage_enums.dart';

extension RelationshipTypeLocalization on RelationshipType {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case RelationshipType.talkingStage:
        return l10n.relationshipTypeTalkingStage;
      case RelationshipType.situationship:
        return l10n.relationshipTypeSituationship;
      case RelationshipType.dating:
        return l10n.relationshipTypeDating;
      case RelationshipType.relationship:
        return l10n.relationshipTypeRelationship;
      case RelationshipType.breakupEx:
        return l10n.relationshipTypeBreakupEx;
      case RelationshipType.crush:
        return l10n.relationshipTypeCrush;
      case RelationshipType.undefined:
        return l10n.relationshipTypeUndefined;
    }
  }
}

extension ContactFrequencyLocalization on ContactFrequency {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case ContactFrequency.none:
        return l10n.crushContactFrequencyNone;
      case ContactFrequency.occasional:
        return l10n.crushContactFrequencyOccasional;
      case ContactFrequency.regular:
        return l10n.crushContactFrequencyRegular;
    }
  }
}

extension PersonReactionLocalization on PersonReaction {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case PersonReaction.noReaction:
        return l10n.crushPersonReactionNoReaction;
      case PersonReaction.friendlyNeutral:
        return l10n.crushPersonReactionFriendlyNeutral;
      case PersonReaction.noticeablyDifferent:
        return l10n.crushPersonReactionNoticeablyDifferent;
    }
  }
}

extension SignalClarityLocalization on SignalClarity {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case SignalClarity.nothing:
        return l10n.crushSignalClarityNothing;
      case SignalClarity.ambiguous:
        return l10n.crushSignalClarityAmbiguous;
      case SignalClarity.clearlyPositive:
        return l10n.crushSignalClarityClearlyPositive;
    }
  }
}

extension BlockadeTypeLocalization on BlockadeType {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BlockadeType.barelyKnow:
        return l10n.crushBlockadeTypeBarelyKnow;
      case BlockadeType.unclearStanding:
        return l10n.crushBlockadeTypeUnclearStanding;
      case BlockadeType.selfHesitation:
        return l10n.crushBlockadeTypeSelfHesitation;
    }
  }
}

extension SituationDirectionLocalization on SituationDirection {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case SituationDirection.notMoving:
        return l10n.crushSituationDirectionNotMoving;
      case SituationDirection.hardToRead:
        return l10n.crushSituationDirectionHardToRead;
      case SituationDirection.slowlyMoving:
        return l10n.crushSituationDirectionSlowlyMoving;
    }
  }
}

extension ContactInitiativeLocalization on ContactInitiative {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case ContactInitiative.mostlyMe:
        return l10n.talkingStageContactInitiativeMostlyMe;
      case ContactInitiative.roughlyEqual:
        return l10n.talkingStageContactInitiativeRoughlyEqual;
      case ContactInitiative.mostlyThem:
        return l10n.talkingStageContactInitiativeMostlyThem;
    }
  }
}

extension InterestQualityLocalization on InterestQuality {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case InterestQuality.reserved:
        return l10n.talkingStageInterestQualityReserved;
      case InterestQuality.hardToRead:
        return l10n.talkingStageInterestQualityHardToRead;
      case InterestQuality.feelsGenuine:
        return l10n.talkingStageInterestQualityFeelsGenuine;
    }
  }
}

extension ContactConsistencyLocalization on ContactConsistency {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case ContactConsistency.keepsBreaking:
        return l10n.talkingStageContactConsistencyKeepsBreaking;
      case ContactConsistency.comesInWaves:
        return l10n.talkingStageContactConsistencyComesInWaves;
      case ContactConsistency.stable:
        return l10n.talkingStageContactConsistencyStable;
    }
  }
}

extension TalkingStageBlockadeLocalization on TalkingStageBlockade {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case TalkingStageBlockade.tooLittleKnowledge:
        return l10n.talkingStageBlockadeTooLittleKnowledge;
      case TalkingStageBlockade.oneKeepsDistance:
        return l10n.talkingStageBlockadeOneKeepsDistance;
      case TalkingStageBlockade.unclearIfMutual:
        return l10n.talkingStageBlockadeUnclearIfMutual;
    }
  }
}

extension TalkingStageDirectionLocalization on TalkingStageDirection {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case TalkingStageDirection.stagnating:
        return l10n.talkingStageDirectionStagnating;
      case TalkingStageDirection.hardToRead:
        return l10n.talkingStageDirectionHardToRead;
      case TalkingStageDirection.movingForward:
        return l10n.talkingStageDirectionMovingForward;
    }
  }
}

extension SituationshipClarityLocalization on SituationshipClarity {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case SituationshipClarity.neverSpoken:
        return l10n.situationshipClarityNeverSpoken;
      case SituationshipClarity.hintedNotNamed:
        return l10n.situationshipClarityHintedNotNamed;
      case SituationshipClarity.bothKnow:
        return l10n.situationshipClarityBothKnow;
    }
  }
}

extension CommitmentAvoidanceLocalization on CommitmentAvoidance {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case CommitmentAvoidance.themMore:
        return l10n.situationshipCommitmentAvoidanceThemMore;
      case CommitmentAvoidance.bothAvoiding:
        return l10n.situationshipCommitmentAvoidanceBothAvoiding;
      case CommitmentAvoidance.meMore:
        return l10n.situationshipCommitmentAvoidanceMeMore;
    }
  }
}

extension EmotionalBalanceLocalization on EmotionalBalance {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case EmotionalBalance.iInvestMore:
        return l10n.situationshipEmotionalBalanceIInvestMore;
      case EmotionalBalance.roughlyEqual:
        return l10n.situationshipEmotionalBalanceRoughlyEqual;
      case EmotionalBalance.theyInvestMore:
        return l10n.situationshipEmotionalBalanceTheyInvestMore;
    }
  }
}

extension StayReasonLocalization on StayReason {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case StayReason.connectionFeelsReal:
        return l10n.situationshipStayReasonConnectionFeelsReal;
      case StayReason.fearOfLosingIt:
        return l10n.situationshipStayReasonFearOfLosingIt;
      case StayReason.hopingItSelfResolves:
        return l10n.situationshipStayReasonHopingItSelfResolves;
    }
  }
}

extension SituationshipDirectionLocalization on SituationshipDirection {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case SituationshipDirection.goingInCircles:
        return l10n.situationshipDirectionGoingInCircles;
      case SituationshipDirection.hardToGrasp:
        return l10n.situationshipDirectionHardToGrasp;
      case SituationshipDirection.slowlyMoving:
        return l10n.situationshipDirectionSlowlyMoving;
    }
  }
}

extension BreakupInitiativeLocalization on BreakupInitiative {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BreakupInitiative.iEndedIt:
        return l10n.breakupInitiativeIEndedIt;
      case BreakupInitiative.mutual:
        return l10n.breakupInitiativeMutual;
      case BreakupInitiative.theyEndedIt:
        return l10n.breakupInitiativeTheyEndedIt;
    }
  }
}

extension BreakupContactLocalization on BreakupContact {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BreakupContact.none:
        return l10n.breakupContactNone;
      case BreakupContact.sporadic:
        return l10n.breakupContactSporadic;
      case BreakupContact.regular:
        return l10n.breakupContactRegular;
    }
  }
}

extension BreakupUnresolvedLocalization on BreakupUnresolved {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BreakupUnresolved.nothingReally:
        return l10n.breakupUnresolvedNothingReally;
      case BreakupUnresolved.feelingsStillThere:
        return l10n.breakupUnresolvedFeelingsStillThere;
      case BreakupUnresolved.concreteConflict:
        return l10n.breakupUnresolvedConcreteConflict;
    }
  }
}

extension BreakupEmotionalStandLocalization on BreakupEmotionalStand {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BreakupEmotionalStand.movingOn:
        return l10n.breakupEmotionalStandMovingOn;
      case BreakupEmotionalStand.backAndForth:
        return l10n.breakupEmotionalStandBackAndForth;
      case BreakupEmotionalStand.wantItBack:
        return l10n.breakupEmotionalStandWantItBack;
    }
  }
}

extension BreakupDirectionLocalization on BreakupDirection {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BreakupDirection.becomingClearer:
        return l10n.breakupDirectionBecomingClearer;
      case BreakupDirection.staysUnclear:
        return l10n.breakupDirectionStaysUnclear;
      case BreakupDirection.pullingMeBack:
        return l10n.breakupDirectionPullingMeBack;
    }
  }
}

extension RelationshipChangeLocalization on RelationshipChange {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case RelationshipChange.stable:
        return l10n.relationshipChangeStable;
      case RelationshipChange.driftedApart:
        return l10n.relationshipChangeDriftedApart;
      case RelationshipChange.concreteTensions:
        return l10n.relationshipChangeConcreteTensions;
    }
  }
}

extension ConflictStyleLocalization on ConflictStyle {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case ConflictStyle.weAddressIt:
        return l10n.relationshipConflictStyleWeAddressIt;
      case ConflictStyle.weAvoidIt:
        return l10n.relationshipConflictStyleWeAvoidIt;
      case ConflictStyle.escalatesOrLingers:
        return l10n.relationshipConflictStyleEscalatesOrLingers;
    }
  }
}

extension EmotionalClosenessLocalization on EmotionalCloseness {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case EmotionalCloseness.closeAndConnected:
        return l10n.relationshipEmotionalClosenessCloseAndConnected;
      case EmotionalCloseness.fluctuating:
        return l10n.relationshipEmotionalClosenessFluctuating;
      case EmotionalCloseness.clearlyDistant:
        return l10n.relationshipEmotionalClosenessClearlyDistant;
    }
  }
}

extension RelationshipDoubtLocalization on RelationshipDoubt {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case RelationshipDoubt.sameDirection:
        return l10n.relationshipDoubtSameDirection;
      case RelationshipDoubt.oneHasChanged:
        return l10n.relationshipDoubtOneHasChanged;
      case RelationshipDoubt.foundationHolding:
        return l10n.relationshipDoubtFoundationHolding;
    }
  }
}

extension RelationshipDirectionLocalization on RelationshipDirection {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case RelationshipDirection.workingOnIt:
        return l10n.relationshipDirectionWorkingOnIt;
      case RelationshipDirection.hardToRead:
        return l10n.relationshipDirectionHardToRead;
      case RelationshipDirection.slowlyDrifting:
        return l10n.relationshipDirectionSlowlyDrifting;
    }
  }
}

extension CurrentConcernLocalization on CurrentConcern {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case CurrentConcern.trust:
        return l10n.concernTrust;
      case CurrentConcern.mixedSignals:
        return l10n.concernMixedSignals;
      case CurrentConcern.futurePotential:
        return l10n.concernFuturePotential;
      case CurrentConcern.commitment:
        return l10n.concernCommitment;
      case CurrentConcern.emotionalDistance:
        return l10n.concernEmotionalDistance;
      case CurrentConcern.reunion:
        return l10n.concernReunion;
      case CurrentConcern.redFlags:
        return l10n.concernRedFlags;
      case CurrentConcern.general:
        return l10n.concernGeneral;
    }
  }
}
