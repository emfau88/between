import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class FrictionGenerator {
  const FrictionGenerator();

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final highFriction =
        profile.trustFrictionBand.index >= SignalScoreBand.active.index;

    return PremiumInsightSection(
      title: languageCode == 'de'
          ? 'Was Reibung erzeugt'
          : 'What creates friction',
      body: languageCode == 'de'
          ? _deBody(relationshipType: relationshipType, highFriction: highFriction)
          : _enBody(
              relationshipType: relationshipType,
              highFriction: highFriction,
            ),
    );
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

  String _deBody({
    required RelationshipType relationshipType,
    required bool highFriction,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highFriction
            ? 'Das Muster ist: er gibt ein Signal, du reagierst darauf, er zieht sich zurueck. Dann gibt er wieder ein Signal. Das ist kein schlechtes Timing - das ist ein Regelkreis der fuer ihn funktioniert.'
            : 'Die Signale kommen und gehen ohne klares Muster. Das erzeugt Interpretationsarbeit auf deiner Seite - weil du versuchst aus inkonsistentem Verhalten eine Aussage zu lesen.';
      case RelationshipType.talkingStage:
        return highFriction
            ? 'Jedes Mal wenn du mehr investierst wird er etwas weniger praesent. Jedes Mal wenn du dich zurueckziehst meldet er sich wieder. Das klingt nach Interesse - ist aber ein Gleichgewicht das er unbewusst reguliert.'
            : 'Der Kontakt bricht immer wieder ab. Nicht dramatisch - einfach unregelmaessig. Das erzeugt keine Sicherheit ueber den Stand der Sache.';
      case RelationshipType.situationship:
        return highFriction
            ? 'Jedes Mal wenn Klarheit moeglich waere, wird sie verschoben. Das ist kein Zufall. Nicht-Benennung hat eine Funktion - sie haelt die Situation offen fuer denjenigen der weniger festlegen will.'
            : 'Die Verbindung bleibt in einem Zwischenzustand. Nah genug um bedeutsam zu wirken, unklar genug um nicht entschieden zu werden.';
      case RelationshipType.breakupEx:
        return highFriction
            ? 'Du verarbeitest aktiv. Er hat sich wahrscheinlich bereits weiter bewegt. Das ist kein Urteil - das ist ein zeitlicher Versatz der haeufig vorkommt und der den Schmerz einseitig macht.'
            : 'Es gibt keinen aktiven Kontakt mehr. Aber innerlich wiederholen sich Szenarien - was gesagt wurde, was haette anders sein koennen. Das ist der Mechanismus der dich festhaelt.';
      case RelationshipType.relationship:
        return highFriction
            ? 'Konflikte werden nicht geloest - sie werden umgangen. Das haelt den Frieden kurzfristig. Langfristig baut es Distanz auf die sich langsam normalisiert.'
            : 'Nichts eskaliert. Aber nichts wird auch wirklich besprochen. Die Stille zwischen euch ist nicht entspannt - sie ist ausgewichen.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highFriction
            ? 'Sobald einer von euch mehr Naehe oder Klarheit sucht, zieht sich der andere eher weg. Dadurch bleibt das Muster aktiv, ohne wirklich stabiler zu werden.'
            : 'Der Kontakt bleibt unregelmaessig genug, dass du keine saubere Aussage aus ihm lesen kannst. Genau das produziert immer neue Interpretation.';
    }
  }

  String _enBody({
    required RelationshipType relationshipType,
    required bool highFriction,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highFriction
            ? 'The pattern is this: he gives a signal, you respond to it, then he pulls back. Then he gives another signal. That is not bad timing. It is a loop that works for him.'
            : 'The signals come and go without a clear pattern. That creates interpretive work on your side because you are trying to read meaning out of inconsistent behavior.';
      case RelationshipType.talkingStage:
        return highFriction
            ? 'Each time you invest more, he becomes a little less present. Each time you pull back, he returns. That can sound like interest, but it is really a balance he is regulating without naming it.'
            : 'Contact keeps dropping off. Not dramatically, just irregularly. That gives you no real security about where this stands.';
      case RelationshipType.situationship:
        return highFriction
            ? 'Every time clarity becomes possible, it gets postponed. That is not random. Not naming it has a function: it keeps the situation open for the person who wants less commitment.'
            : 'The connection stays in an in-between state. Close enough to feel meaningful, unclear enough to avoid a real decision.';
      case RelationshipType.breakupEx:
        return highFriction
            ? 'You are processing this actively. He has probably moved further ahead already. That is not a moral judgment. It is a timing gap that happens often, and it makes the pain uneven.'
            : 'There is no active contact anymore, but internally the same scenarios keep replaying: what was said, what could have gone differently. That is the mechanism keeping you stuck.';
      case RelationshipType.relationship:
        return highFriction
            ? 'Conflicts do not get resolved, they get worked around. That protects the peace in the short term. Over time it builds distance that slowly starts to feel normal.'
            : 'Nothing explodes, but nothing really gets discussed either. The silence between you is not relaxed. It is avoidance.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highFriction
            ? 'As soon as one of you reaches for more closeness or clarity, the other pulls back. That keeps the pattern alive without making it more stable.'
            : 'Contact stays inconsistent enough that you cannot read a clean meaning from it. That is what keeps generating more interpretation.';
    }
  }
}
