import '../../../app/l10n/app_localizations.dart';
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
