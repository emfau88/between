import '../../../scanner/domain/relationship_type.dart';
import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class HiddenImbalanceGenerator {
  const HiddenImbalanceGenerator();

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final relationshipType = _normalizedType(input.relationshipType);
    final highImbalance =
        profile.imbalanceBand.index >= SignalScoreBand.active.index;

    return PremiumInsightSection(
      title: languageCode == 'de'
          ? 'Verdeckte Schieflage'
          : 'Hidden imbalance',
      body: languageCode == 'de'
          ? _deBody(
              relationshipType: relationshipType,
              highImbalance: highImbalance,
            )
          : _enBody(
              relationshipType: relationshipType,
              highImbalance: highImbalance,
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
    required bool highImbalance,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highImbalance
            ? 'Du beobachtest. Du interpretierst. Du wartest. Er lebt sein Leben. Das ist keine gemeinsame emotionale Investition - das ist einseitige Aufmerksamkeit.'
            : 'Ein Teil von dir beschaeftigt sich mehr mit dieser Verbindung als er es tut. Das ist noch kein Problem - aber es ist eine Asymmetrie die sich ausweitet wenn sie nicht bemerkt wird.';
      case RelationshipType.talkingStage:
        return highImbalance
            ? 'Du traegst die emotionale Arbeit dieser Verbindung. Du initiierst, du interpretierst, du haeltst es am Laufen. Er nimmt teil wenn es sich ergibt. Das ist kein Gleichgewicht.'
            : 'Wer mehr investiert ist noch nicht eindeutig. Aber die Tendenz geht in eine Richtung - und du spuerst das bereits.';
      case RelationshipType.situationship:
        return highImbalance
            ? 'Du investierst mehr. Du denkst mehr darueber nach. Du traegst die Unsicherheit. Er hat den Vorteil der Offenheit ohne ihre Kosten zu tragen.'
            : 'Das Ungleichgewicht ist noch nicht dramatisch. Aber einer von euch hat mehr zu verlieren wenn sich das hier aufloest - und das ist wahrscheinlich nicht er.';
      case RelationshipType.breakupEx:
        return highImbalance
            ? 'Du verarbeitest. Du trauerst. Du fragst dich was haette anders sein koennen. Er hat sich wahrscheinlich bereits weiter bewegt. Das ist der emotionale Preis des Endes - er wird selten gleichzeitig bezahlt.'
            : 'Die emotionale Restbindung ist auf deiner Seite staerker. Das bedeutet nicht dass das Ende falsch war - aber es bedeutet dass du noch verarbeitest was er vielleicht bereits abgeschlossen hat.';
      case RelationshipType.relationship:
        return highImbalance
            ? 'Einer von euch kaempft mehr fuer diese Beziehung als der andere. Das muss nicht bewusst passieren - aber es passiert. Und derjenige der mehr kaempft erschoepft sich langsam.'
            : 'Die Investition ist nicht mehr gleichmaessig verteilt. Das ist noch kein Urteil - aber es ist ein Muster das sich ohne Benennung weiter verschiebt.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highImbalance
            ? 'Eine Person traegt hier mehr Unsicherheit, mehr Warten und mehr innere Arbeit. Die andere kann beweglicher bleiben. Das ist der eigentliche Preisunterschied.'
            : 'Noch ist die Schieflage nicht voll ausgebildet. Aber eine Person richtet sich bereits staerker nach dieser Verbindung aus als die andere.';
    }
  }

  String _enBody({
    required RelationshipType relationshipType,
    required bool highImbalance,
  }) {
    switch (relationshipType) {
      case RelationshipType.crush:
        return highImbalance
            ? 'You are the one watching, interpreting, and waiting while he lives his life. That is not shared emotional investment. It is one-sided attention.'
            : 'Part of you is already more occupied with this connection than he is. That is not a crisis yet, but it is an asymmetry that grows if it goes unspoken.';
      case RelationshipType.talkingStage:
        return highImbalance
            ? 'You are carrying the emotional labor of this connection. You initiate, you interpret, you keep it alive. He takes part when it suits the moment. That is not balance.'
            : 'It is not fully obvious yet who is investing more. But the tendency is already leaning in one direction, and you can feel it.';
      case RelationshipType.situationship:
        return highImbalance
            ? 'You are investing more. You think about it more. You carry the uncertainty. He gets the benefit of openness without paying its emotional cost.'
            : 'The imbalance is not dramatic yet. But one of you has more to lose if this falls apart, and it is probably not him.';
      case RelationshipType.breakupEx:
        return highImbalance
            ? 'You are processing, grieving, and replaying what could have gone differently. He has probably moved further ahead already. That is the emotional price of an ending, and it is rarely paid at the same time.'
            : 'The emotional residue is stronger on your side. That does not mean the breakup was wrong, but it does mean you are still processing something he may already have closed.';
      case RelationshipType.relationship:
        return highImbalance
            ? 'One of you is fighting harder for this relationship than the other. That does not have to be deliberate, but it is happening. And the one fighting harder is slowly burning out.'
            : 'The investment is no longer distributed evenly. That is not a verdict yet, but it is a pattern that keeps shifting further if nobody names it.';
      case RelationshipType.undefined:
      case RelationshipType.dating:
        return highImbalance
            ? 'One person here is carrying more waiting, more uncertainty, and more inner work. The other can stay more mobile. That is the real imbalance.'
            : 'The imbalance is not fully pronounced yet, but one person is already orienting around this connection more than the other.';
    }
  }
}
