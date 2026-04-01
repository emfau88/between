import '../../../app/l10n/app_localizations.dart';
import '../domain/crush_signal_enums.dart';
import '../domain/current_concern.dart';
import '../domain/relationship_type.dart';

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
