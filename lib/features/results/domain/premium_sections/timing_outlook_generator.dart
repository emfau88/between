import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class TimingOutlookGenerator {
  const TimingOutlookGenerator();

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final highPull =
        profile.futurePullBand.index >= SignalScoreBand.active.index;

    return PremiumInsightSection(
      title: languageCode == 'de'
          ? 'Timing und Ausblick'
          : 'Timing and outlook',
      body: languageCode == 'de'
          ? _deBody(relationshipType: relationshipType, highPull: highPull)
          : _enBody(relationshipType: relationshipType, highPull: highPull),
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
    required bool highPull,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highPull
            ? 'Wenn das Muster so bleibt - du reagierst auf seine Signale, er gibt sie unregelmaessig - wirst du in einigen Wochen noch an derselben Stelle stehen. Er hat keinen Anreiz etwas zu aendern solange der aktuelle Zustand fuer ihn funktioniert.'
            : 'Ohne einen klaren Moment der Eindeutigkeit - von dir oder von ihm - bleibt diese Situation offen und unentschieden. Offene Situationen loesen sich selten von selbst.';
      case RelationshipType.talkingStage:
        return highPull
            ? 'Wenn du weiter initiierst und er weiter reagiert ohne selbst anzufangen, verschiebt sich das Gleichgewicht weiter in eine Richtung. Irgendwann wird klar ob das sein Maximum war.'
            : 'Ohne eine Veraenderung im Rhythmus - wer initiiert, wer folgt - bleibt der Stand dieser Sache unklar. Das kann sich halten, aber es kann sich auch still aufloesen.';
      case RelationshipType.situationship:
        return highPull
            ? 'Wenn keiner von euch benennt was das ist, bleibt es was es ist. Das ist keine temporaere Phase - das ist das Gleichgewicht dieser Verbindung solange keiner etwas veraendert.'
            : 'Diese Verbindung kann noch lange so weiterexistieren. Aber sie wird sich wahrscheinlich nicht von selbst klaeren - dafuer braeuchte es einen Moment der Benennung.';
      case RelationshipType.breakupEx:
        return highPull
            ? 'Ohne eine Veraenderung in der inneren Verarbeitung - Abstand, Klarheit, bewusste Losloesung - bleibt die emotionale Bindung aktiv. Zeit allein loest das nicht.'
            : 'Die Intensitaet wird mit der Zeit nachlassen. Aber der Prozess ist nicht linear. Ohne aktive Verarbeitung kann er laenger dauern als noetig.';
      case RelationshipType.relationship:
        return highPull
            ? 'Wenn Konflikte weiter umgangen werden und Abstand sich weiter normalisiert, driftet diese Beziehung. Nicht durch eine Entscheidung - sondern durch das Fehlen davon.'
            : 'Die Beziehung ist stabil aber nicht lebendig. Wenn sich daran nichts aendert, kann sie so weiterlaufen - aber die Frage ist ob das fuer beide genug ist.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highPull
            ? 'Wenn das Muster gleich bleibt, wird sich eher die Gewoehnung vertiefen als die Klarheit. Bewegung entsteht dann nur oberflaechlich, nicht in der Richtung.'
            : 'Ohne eine sichtbare Veraenderung in Initiative oder Klarheit bleibt diese Verbindung offen. Offenheit kann lange dauern, ohne jemals wirklich weiterzugehen.';
    }
  }

  String _enBody({
    required RelationshipType relationshipType,
    required bool highPull,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highPull
            ? 'If the pattern stays the same, you responding to his signals while he offers them irregularly, you will still be in the same place in a few weeks. He has no reason to change it while the current setup works for him.'
            : 'Without a clear moment of definition, from you or from him, this stays open and undecided. Open situations rarely resolve on their own.';
      case RelationshipType.talkingStage:
        return highPull
            ? 'If you keep initiating and he keeps responding without starting anything himself, the balance will keep shifting in one direction. At some point it becomes clear whether this was already his maximum.'
            : 'Without a change in the rhythm, who initiates and who follows, the state of this stays unclear. It can keep going, but it can also fade out quietly.';
      case RelationshipType.situationship:
        return highPull
            ? 'If neither of you names what this is, it stays what it is. That is not a temporary phase. It is the equilibrium of this connection until someone changes it.'
            : 'This connection can keep existing like this for a long time. But it probably will not clarify itself. That would require a moment of naming it.';
      case RelationshipType.breakupEx:
        return highPull
            ? 'Without a change in your internal processing, distance, clarity, deliberate detachment, the emotional bond stays active. Time alone does not solve that.'
            : 'The intensity will ease with time, but the process is not linear. Without active processing it can take longer than it needs to.';
      case RelationshipType.relationship:
        return highPull
            ? 'If conflicts keep getting avoided and distance keeps getting normalized, this relationship drifts. Not through one decision, but through the absence of one.'
            : 'The relationship is stable but not vivid. If nothing changes, it can keep going like this, but the real question is whether that is enough for both of you.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highPull
            ? 'If the pattern stays the same, familiarity is more likely to deepen than clarity. Movement may happen on the surface, but not in direction.'
            : 'Without a visible change in initiative or clarity, this connection stays open. Openness can last a long time without ever really moving forward.';
    }
  }
}
