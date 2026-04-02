import '../../../scanner/domain/relationship_type.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class ContradictionGenerator {
  const ContradictionGenerator();

  String generate({
    required RelationshipType relationshipType,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final normalizedType = _normalizedType(relationshipType);
    final high = _isHighVariant(normalizedType, profile);

    return languageCode == 'de'
        ? _deText(relationshipType: normalizedType, high: high)
        : _enText(relationshipType: normalizedType, high: high);
  }

  RelationshipType _normalizedType(RelationshipType relationshipType) {
    if (relationshipType == RelationshipType.dating) {
      return RelationshipType.talkingStage;
    }

    return relationshipType;
  }

  bool _isHighVariant(RelationshipType relationshipType, SignalProfile profile) {
    switch (relationshipType) {
      case RelationshipType.crush:
      case RelationshipType.talkingStage:
      case RelationshipType.situationship:
        return profile.imbalanceBand.index >= SignalScoreBand.active.index;
      case RelationshipType.breakupEx:
      case RelationshipType.relationship:
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return profile.tensionBand.index >= SignalScoreBand.active.index;
    }
  }

  String _deText({
    required RelationshipType relationshipType,
    required bool high,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return high
            ? 'Es fuehlt sich wie Interesse an. Aber er investiert nicht - er reagiert nur. Das ist ein wichtiger Unterschied.'
            : 'Es wirkt offen. Aber es bleibt offen weil keiner etwas riskiert - nicht weil es sich noch entwickelt.';
      case RelationshipType.talkingStage:
        return high
            ? 'Du denkst du gibst ihm Raum. Aber was du ihm gibst ist die Information dass du warten wirst.'
            : 'Der Kontakt existiert. Aber Existenz ist nicht dasselbe wie Richtung.';
      case RelationshipType.situationship:
        return high
            ? 'Du glaubst die Verbindung ist stark weil sie so lange schon besteht. Aber Dauer ist kein Beweis fuer Absicht.'
            : 'Es fuehlt sich nach Naehe an. Aber Naehe ohne Klarheit ist Naehe auf seinen Bedingungen.';
      case RelationshipType.breakupEx:
        return high
            ? 'Du denkst du haengst an ihm. Aber was dich wirklich festhaelt ist das unfertige Ende - nicht er.'
            : 'Zeit heilt. Aber nicht automatisch. Ohne aktive Verarbeitung konserviert sie nur.';
      case RelationshipType.relationship:
        return high
            ? 'Ihr habt keinen Streit. Aber kein Streit bedeutet nicht kein Problem - es bedeutet dass Probleme nicht mehr ausgesprochen werden.'
            : 'Es fuehlt sich stabil an. Aber stabil und lebendig sind zwei verschiedene Dinge.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return high
            ? 'Es wirkt intensiv. Aber Intensitaet ist nicht dasselbe wie Gegenseitigkeit.'
            : 'Es fuehlt sich offen an. Aber offen ist nicht automatisch vielversprechend.';
    }
  }

  String _enText({
    required RelationshipType relationshipType,
    required bool high,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return high
            ? 'It feels like interest. But he is not investing, he is only reacting. That is an important difference.'
            : 'It looks open. But it stays open because nobody is risking anything, not because it is still developing.';
      case RelationshipType.talkingStage:
        return high
            ? 'You think you are giving him space. What you are actually giving him is the information that you will wait.'
            : 'The contact exists. But existence is not the same as direction.';
      case RelationshipType.situationship:
        return high
            ? 'You think the connection is strong because it has lasted this long. But duration is not proof of intention.'
            : 'It feels like closeness. But closeness without clarity is closeness on his terms.';
      case RelationshipType.breakupEx:
        return high
            ? 'You think you are attached to him. What is really holding you is the unfinished ending, not him.'
            : 'Time heals, but not automatically. Without active processing it only preserves what is still open.';
      case RelationshipType.relationship:
        return high
            ? 'You are not fighting, but no fighting does not mean no problem. It means the problems are no longer being spoken out loud.'
            : 'It feels stable. But stable and alive are two different things.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return high
            ? 'It looks intense. But intensity is not the same as mutuality.'
            : 'It feels open. But open is not automatically promising.';
    }
  }
}
