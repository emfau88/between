import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import 'contradiction_generator.dart';

class GuidanceSummaryGenerator {
  const GuidanceSummaryGenerator({
    ContradictionGenerator contradictionGenerator =
        const ContradictionGenerator(),
  }) : _contradictionGenerator = contradictionGenerator;

  final ContradictionGenerator _contradictionGenerator;

  PremiumInsightSection generateGuidance({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final high = _isHighGuidanceVariant(relationshipType, profile);
    final contradiction = _contradictionGenerator.generate(
      relationshipType: relationshipType,
      profile: profile,
      languageCode: languageCode,
    );
    final body = languageCode == 'de'
        ? _deGuidanceBody(relationshipType: relationshipType, high: high)
        : _enGuidanceBody(relationshipType: relationshipType, high: high);

    return PremiumInsightSection(
      title: 'Guidance',
      body: '$contradiction $body',
    );
  }

  PremiumInsightSection generateRedGreenSummary({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final high = _isHighSummaryVariant(relationshipType, profile);

    return PremiumInsightSection(
      title: languageCode == 'de' ? 'Kernaussage' : 'Bottom line',
      body: languageCode == 'de'
          ? _deSummaryBody(relationshipType: relationshipType, high: high)
          : _enSummaryBody(relationshipType: relationshipType, high: high),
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

  bool _isHighGuidanceVariant(
    RelationshipType relationshipType,
    SignalProfile profile,
  ) {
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

  bool _isHighSummaryVariant(
    RelationshipType relationshipType,
    SignalProfile profile,
  ) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return profile.tensionBand.index >= SignalScoreBand.active.index;
      case RelationshipType.talkingStage:
        return profile.imbalanceBand.index >= SignalScoreBand.active.index;
      case RelationshipType.situationship:
        return profile.tensionBand.index >= SignalScoreBand.active.index ||
            profile.imbalanceBand.index >= SignalScoreBand.active.index;
      case RelationshipType.breakupEx:
      case RelationshipType.relationship:
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return profile.tensionBand.index >= SignalScoreBand.active.index;
    }
  }

  String _deGuidanceBody({
    required RelationshipType relationshipType,
    required bool high,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return high
            ? 'Du liest seine gelegentliche Waerme als Beweis dass Interesse da ist. Aber Waerme bedeutet nicht Absicht. Er kann dich moegen ohne dich zu priorisieren - und beides gleichzeitig ist moeglich.'
            : 'Du wartest auf ein Signal das klar genug ist um sicher zu sein. Aber wer wirklich interessiert ist macht es klar - ohne dass du auf das richtige Signal warten musst.';
      case RelationshipType.talkingStage:
        return high
            ? 'Du interpretierst sein Antworten als Interesse. Aber Antworten ist nicht dasselbe wie Investieren. Interesse zeigt sich darin wer anfaengt - nicht wer antwortet.'
            : 'Du gibst ihm Spielraum weil du nicht druecken willst. Aber was du als Spielraum gibst erlebt er als Signal dass alles in Ordnung ist. Du kommunizierst Akzeptanz ohne es zu meinen.';
      case RelationshipType.situationship:
        return high
            ? 'Du hoffst dass es sich von selbst klaert. Aber Situationen die sich selbst klaeren sind selten die die beide wirklich wollen - meistens sind es die die einer will und der andere duldet.'
            : 'Du bleibst weil die Verbindung sich echt anfuehlt. Aber echt bedeutet nicht ausreichend. Etwas kann sich bedeutsam anfuehlen und trotzdem nicht funktionieren.';
      case RelationshipType.breakupEx:
        return high
            ? 'Du haeltst nicht nur an ihm fest. Du haeltst an dem fest was am Ende nicht abgeschlossen wurde. Das Unfertige haelt die Verbindung aktiver als die Person selbst.'
            : 'Du fragst dich was du falsch gemacht hast. Aber sein Rueckzug ist wahrscheinlich kein Urteil ueber dich - es ist ein Muster das er auch in anderen Situationen zeigt.';
      case RelationshipType.relationship:
        return high
            ? 'Ihr vermeidet Konflikte um die Beziehung zu schuetzen. Aber was ihr schuetzt indem ihr schweigt ist nicht die Beziehung - es ist die Illusion dass alles okay ist.'
            : 'Du glaubst das ist eine Phase. Aber was du als Phase liest koennte bereits ein neuer Normalzustand sein. Der Unterschied ist ob beide das so benennen wuerden.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return high
            ? 'Du liest Intensitaet als Richtung. Aber etwas kann sich stark anfuehlen und trotzdem nicht in dieselbe Richtung gehen.'
            : 'Du deutest Offenheit als Potenzial. Aber Offenheit kann auch einfach das Fehlen einer Entscheidung sein.';
    }
  }

  String _enGuidanceBody({
    required RelationshipType relationshipType,
    required bool high,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return high
            ? 'You are reading his occasional warmth as proof that interest is there. But warmth is not intention. He can like you without prioritizing you, and both can be true at the same time.'
            : 'You are waiting for a signal clear enough to make you feel safe. But someone who is truly interested makes it clear without forcing you to wait for the right sign.';
      case RelationshipType.talkingStage:
        return high
            ? 'You are interpreting his replies as interest. But replying is not the same as investing. Interest shows up in who starts things, not in who answers.'
            : 'You give him room because you do not want to push. But what you experience as room, he experiences as information that everything is fine. You are communicating acceptance without meaning to.';
      case RelationshipType.situationship:
        return high
            ? 'You are hoping it will clarify itself. But situations that clarify themselves are rarely the ones both people truly want. Most of the time they are the ones one person wants and the other tolerates.'
            : 'You stay because the connection feels real. But real does not mean sufficient. Something can feel meaningful and still not work.';
      case RelationshipType.breakupEx:
        return high
            ? 'You are not only holding on to him. You are holding on to what never got finished at the end. The unfinished part is keeping the connection more active than the person himself.'
            : 'You keep asking what you did wrong. But his withdrawal is probably not a judgment on you. It is more likely a pattern he repeats elsewhere too.';
      case RelationshipType.relationship:
        return high
            ? 'You avoid conflict to protect the relationship. But what you are protecting through silence is not the relationship. It is the illusion that everything is okay.'
            : 'You think this is a phase. But what you are reading as a phase may already be a new normal. The difference is whether both of you would name it that way.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return high
            ? 'You are reading intensity as direction. But something can feel strong and still not be moving the same way for both people.'
            : 'You are reading openness as potential. But openness can also just be the absence of a decision.';
    }
  }

  String _deSummaryBody({
    required RelationshipType relationshipType,
    required bool high,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return high
            ? 'Das hier ist kein Nein - aber es ist auch kein Ja. Es ist ein Muster das weiterlaeuft solange du es laufen laesst. Die Frage ist nicht ob er Interesse hat. Die Frage ist ob sein Interesse gross genug ist um etwas dafuer zu tun.'
            : 'Das Potenzial ist echt - aber es braucht mehr Oberflaeche als ihr gerade habt. Mehr Kontakt wuerde mehr zeigen als jede Interpretation.';
      case RelationshipType.talkingStage:
        return high
            ? 'Du traegst das Momentum. Das kann sich aendern - aber nur wenn du aufhoerst es alleine zu tragen und schaust was dann passiert.'
            : 'Diese Verbindung ist noch offen. Aber offen bedeutet nicht sicher. Was als naechstes passiert haengt davon ab wer als naechstes etwas tut.';
      case RelationshipType.situationship:
        return high
            ? 'Diese Verbindung lebt davon dass sie nicht definiert wird. Sobald sie es wird hoert einer von euch auf zu investieren - und ihr beide wisst nicht sicher wer.'
            : 'Das Potenzial ist da - aber es wartet auf einen Moment der Benennung. Ohne den bleibt es was es ist.';
      case RelationshipType.breakupEx:
        return high
            ? 'Du haengst nicht nur an ihm. Du haengst an dem was nie fertig wurde. Das ist das was verarbeitet werden muss - nicht er.'
            : 'Das Ende ist real. Was noch aktiv ist passiert in dir - und das ist der einzige Teil den du noch beeinflussen kannst.';
      case RelationshipType.relationship:
        return high
            ? 'Diese Beziehung ist nicht vorbei - aber sie laeuft nicht mehr von selbst. Was sie braucht ist eine bewusste Entscheidung fuereinander. Nicht mehr Routine.'
            : 'Die Verbindung ist noch da. Aber sie braucht mehr als Gewohnheit um lebendig zu bleiben.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return high
            ? 'Diese Verbindung lebt gerade mehr von Offenheit als von klarer Richtung. Entscheidend ist nicht wie intensiv sie sich anfuehlt, sondern ob jemand sie wirklich fuehrt.'
            : 'Hier ist noch nichts entschieden. Aber genau das darf nicht mit Sicherheit verwechselt werden.';
    }
  }

  String _enSummaryBody({
    required RelationshipType relationshipType,
    required bool high,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return high
            ? 'This is not a no, but it is not a yes either. It is a pattern that keeps running as long as you keep letting it run. The question is not whether he has interest. The question is whether his interest is strong enough to make him do something about it.'
            : 'The potential is real, but it needs more surface than you currently have. More contact would show more than any amount of interpretation.';
      case RelationshipType.talkingStage:
        return high
            ? 'You are carrying the momentum. That can change, but only if you stop carrying it alone and see what happens next.'
            : 'This connection is still open. But open does not mean secure. What happens next depends on who does something next.';
      case RelationshipType.situationship:
        return high
            ? 'This connection depends on not being defined. The moment it gets defined, one of you stops investing, and neither of you feels fully sure who that would be.'
            : 'The potential is there, but it is waiting for a moment of naming. Without that, it stays what it is.';
      case RelationshipType.breakupEx:
        return high
            ? 'You are not only attached to him. You are attached to what never got finished. That is what has to be processed, not him.'
            : 'The ending is real. What is still active is happening inside you, and that is the only part you can still influence.';
      case RelationshipType.relationship:
        return high
            ? 'This relationship is not over, but it is no longer running on its own. What it needs is a deliberate choice for each other, not more routine.'
            : 'The connection is still there. But it needs more than habit if it is going to stay alive.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return high
            ? 'This connection is currently living more on openness than on clear direction. What matters is not how intense it feels, but whether anyone is actually leading it somewhere.'
            : 'Nothing is decided here yet, but that should not be mistaken for security.';
    }
  }
}
