import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class CoreDynamicGenerator {
  const CoreDynamicGenerator();

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final highTension =
        profile.tensionBand.index >= SignalScoreBand.active.index;

    return PremiumInsightSection(
      title: languageCode == 'de' ? 'Kerndynamik' : 'Core dynamic',
      body: languageCode == 'de'
          ? _deBody(relationshipType: relationshipType, highTension: highTension)
          : _enBody(relationshipType: relationshipType, highTension: highTension),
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
    required bool highTension,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highTension
            ? 'Er bestimmt durch sein Verhalten wann Kontakt stattfindet. Du passt dich an seinen Rhythmus an - auch wenn du es nicht so nennst. Das ist keine gemeinsame Dynamik. Das ist eine einseitige Taktung.'
            : 'Ihr habt Kontakt, aber er laeuft nicht gleichmaessig. Wer wann antwortet und wer wann schweigt - das formt den Rhythmus dieser Verbindung mehr als irgendwelche Gefuehle.';
      case RelationshipType.talkingStage:
        return highTension
            ? 'Du haeltst den Kontakt am Laufen. Er antwortet wenn du schreibst. Aber er faengt nie selbst an. Das ist keine ausgeglichene Investition - das ist Reaktivitaet.'
            : 'Der Kontakt existiert, aber er hat keinen gleichmaessigen Rhythmus. Einer von euch setzt die Frequenz, der andere folgt. Das sagt mehr ueber den Stand dieser Sache aus als jedes einzelne Gespraech.';
      case RelationshipType.situationship:
        return highTension
            ? 'Was zwischen euch passiert ist real - aber es laeuft nach seinen Bedingungen. Er hat den Vorteil der Nicht-Definition. Du traegst die emotionale Arbeit des Wartens.'
            : 'Ihr bewegt euch umeinander herum ohne dass jemand die Richtung vorgibt. Wer naeher kommt und wer Abstand haelt - das wechselt. Aber das Muster selbst bleibt.';
      case RelationshipType.breakupEx:
        return highTension
            ? 'Die Verbindung wurde formal beendet. Aber emotional laeuft sie weiter - in dir. Er hat den Ausgang kontrolliert. Du verarbeitest noch.'
            : 'Es gibt keinen aktiven Kontakt mehr. Aber innerlich ist die Verbindung noch nicht abgeschlossen. Was weiterlaeuft passiert in dir, nicht zwischen euch.';
      case RelationshipType.relationship:
        return highTension
            ? 'Ihr teilt denselben Alltag, aber nicht mehr dieselbe emotionale Frequenz. Konflikte werden umgangen. Abstand waechst still. Das passiert nicht zufaellig.'
            : 'Die Beziehung laeuft - aber sie laeuft eher aus Gewohnheit als aus aktiver Wahl. Wer was traegt und wer was vermeidet hat sich langsam verschoben.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highTension
            ? 'Eine Person setzt hier den Rhythmus deutlicher als die andere. Gerade dadurch fuehlt sich dieselbe Verbindung fuer euch nicht gleich offen oder gleich sicher an.'
            : 'Diese Verbindung hat Kontakt, aber keinen wirklich gemeinsamen Takt. Wer nach vorne geht und wer stehen bleibt verteilt sich nicht gleichmaessig.';
    }
  }

  String _enBody({
    required RelationshipType relationshipType,
    required bool highTension,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highTension
            ? 'He sets the timing of contact through his behavior. You adjust to his rhythm, even if you do not call it that. This is not a shared dynamic. It is one-sided pacing.'
            : 'You do have contact, but it does not move evenly. Who answers when and who goes quiet when shapes the rhythm of this connection more than any feelings do.';
      case RelationshipType.talkingStage:
        return highTension
            ? 'You are the one keeping contact alive. He responds when you reach out, but he does not really start it himself. That is not balanced investment. That is reactivity.'
            : 'The contact exists, but it does not have a steady rhythm. One of you sets the frequency, the other follows. That says more about the state of this than any single conversation does.';
      case RelationshipType.situationship:
        return highTension
            ? 'What is happening between you is real, but it runs on his terms. He gets the advantage of not defining it. You carry the emotional labor of waiting.'
            : 'You keep moving around each other without either of you setting the direction. Who moves closer and who pulls back changes, but the pattern itself stays the same.';
      case RelationshipType.breakupEx:
        return highTension
            ? 'The connection ended formally, but emotionally it is still running in you. He controlled the exit. You are still processing it.'
            : 'There is no active contact anymore, but internally the connection is not finished. What is still running is happening inside you, not between you.';
      case RelationshipType.relationship:
        return highTension
            ? 'You share the same daily life, but not the same emotional frequency anymore. Conflict gets avoided. Distance grows quietly. This is not happening by accident.'
            : 'The relationship is still running, but more out of habit than active choice. Who carries what and who avoids what has shifted slowly over time.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highTension
            ? 'One person is setting the rhythm here more than the other. That is why the same connection does not feel equally open or equally secure to both of you.'
            : 'There is contact here, but not a truly shared pace. Who moves forward and who holds back is not distributed evenly.';
    }
  }
}
