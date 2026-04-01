import '../../scanner/domain/relationship_type.dart';
import 'crush_profile_bands.dart';
import 'signal_profile.dart';
import 'signal_score_band.dart';

class TeaserLineGenerators {
  const TeaserLineGenerators();

  String tensionLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final crushLine = _crushTensionLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (crushLine != null) {
      return crushLine;
    }

    final intense =
        profile.tensionBand == SignalScoreBand.intense ||
        profile.trustFrictionBand == SignalScoreBand.intense;

    if (languageCode == 'de') {
      if (intense) {
        return 'Die groesste Spannung wirkt nicht offen, sondern in dem, was unausgesprochen zwischen euch stehen bleibt.';
      }

      if (profile.imbalanceBand == SignalScoreBand.intense) {
        return 'Die Dynamik kippt leicht, weil eine Person emotional mehr investiert wirkt als die andere.';
      }

      return 'Hier liegt Reibung unter der Oberflaeche, auch wenn nicht jeder Moment direkt angespannt aussieht.';
    }

    if (intense) {
      return 'The strongest tension does not look loud at first. It sits in what remains unspoken between you.';
    }

    if (profile.imbalanceBand == SignalScoreBand.intense) {
      return 'This dynamic tilts easily because one person seems to be carrying more emotional weight than the other.';
    }

    return 'There is friction under the surface here, even when the connection does not look openly strained.';
  }

  String potentialLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final crushLine = _crushPotentialLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (crushLine != null) {
      return crushLine;
    }

    final strongPotential =
        profile.attractionBand.index >= SignalScoreBand.active.index &&
        profile.futurePullBand.index >= SignalScoreBand.active.index;

    if (languageCode == 'de') {
      if (strongPotential) {
        return 'Gerade weil die Anziehung und der Zukunftszug gleichzeitig hoch wirken, laesst sich diese Verbindung nicht einfach abschreiben.';
      }

      if (profile.emotionalAlignmentBand.index >=
          SignalScoreBand.active.index) {
        return 'Es gibt genug emotionale Resonanz, damit zwischen euch noch etwas Ehrliches wachsen kann.';
      }

      return 'Das Potenzial liegt hier eher in Klarheit als in Perfektion, und genau das koennte den Unterschied machen.';
    }

    if (strongPotential) {
      return 'Because attraction and future pull both read high, this connection does not look easy to dismiss.';
    }

    if (profile.emotionalAlignmentBand.index >= SignalScoreBand.active.index) {
      return 'There is enough emotional resonance here for something more honest to grow between you.';
    }

    return 'The potential here is more about clarity than perfection, and that may be the part that matters.';
  }

  String lockedHook({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final crushLine = _crushLockedHook(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (crushLine != null) {
      return crushLine;
    }

    final trustHeavy =
        profile.trustFrictionBand.index >= SignalScoreBand.active.index;
    final futureHeavy = profile.futurePullBand == SignalScoreBand.intense;

    if (languageCode == 'de') {
      if (trustHeavy) {
        return 'Gesperrt ist vor allem der Teil, der zeigt, wo Vertrauen aufgebaut wird und wo Misstrauen weiterarbeitet.';
      }

      if (futureHeavy) {
        return 'Gesperrt bleibt die tiefere Lesart, warum diese Verbindung emotional weiter nach vorne zieht als logisch erwartet.';
      }

      return 'Gesperrt bleibt die tiefere Dynamik, also der Teil, der erklaert, was euch bindet und was euch gleichzeitig bremst.';
    }

    if (trustHeavy) {
      return 'The locked part is the deeper read on where trust can still build and where doubt keeps doing damage.';
    }

    if (futureHeavy) {
      return 'What stays locked is the deeper reason this connection keeps pulling forward more strongly than logic would suggest.';
    }

    return 'What stays locked is the deeper dynamic: the part that explains what keeps pulling you together and what keeps slowing this down.';
  }

  String? _crushTensionLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestCrushCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.crush) {
        return languageCode == 'de'
            ? 'Hier gibt es Anziehung in Gedanken, aber noch zu wenig Klarheit, um die Dynamik sauber zu lesen. Was genau zwischen euch wirkt, laesst sich erst einordnen, wenn mehr Oberflaeche da ist.'
            : 'There is attraction in thought here, but not yet enough clarity to read the dynamic cleanly. What is actually at work between you will only become readable once there is more to go on.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _CrushCombo.a:
          return 'Diese Verbindung existiert noch fast nur in dir. Was zurueckkommt ist zu wenig um daraus etwas zu lesen. Das Haupthindernis ist schlicht Naehe - ihr kennt euch noch nicht gut genug. Solange das so bleibt, kann nichts entstehen. Nicht weil es keine Chance gibt - sondern weil sie noch keine Oberflaeche hat, auf der sich etwas entwickeln koennte.';
        case _CrushCombo.b:
          return 'Ihr habt Kontakt, und die Signale sind da - aber sie widersprechen sich. Mal wirkt sie interessiert, dann wieder so distanziert als waere nichts gewesen. Das Problem ist nicht sie. Es ist, dass du nicht weisst wie du das einordnen sollst. Und genau das haelt dich fest. Die Unklarheit loest sich nicht durch Warten - sie braucht einen Moment der Eindeutigkeit. Von dir oder von ihr.';
        case _CrushCombo.c:
          return 'Ihr seid praesent fuereinander, und sie verhaelt sich dir gegenueber anders als mit anderen. Das ist kein Zufall - und du weisst das. Die Situation waere offen genug. Was bremst, kommt von dir. Nicht weil du keine Chance hast - sondern weil du sie nicht nutzt.';
      }
    }

    switch (combo) {
      case _CrushCombo.a:
        return 'This connection still exists mostly inside you. What comes back is too little to read clearly. The main obstacle is simple proximity: you do not know each other well enough yet. As long as that stays true, nothing can really form. Not because there is no chance, but because there is still no surface where something between you can start to grow.';
      case _CrushCombo.b:
        return 'You do have contact, and the signals are there, but they contradict each other. At times she seems interested, then distant again as if nothing happened. The problem is not just her. It is that you do not know how to place what you are seeing, and that is what keeps you stuck. This kind of uncertainty does not resolve itself through waiting. It needs a moment of clarity, from you or from her.';
      case _CrushCombo.c:
        return 'You are clearly on each other\'s radar, and she behaves differently with you than with other people. That is not random, and you already know it. The situation is open enough. What slows this down is coming from you. Not because you have no chance, but because you are not using the opening that is already there.';
    }
  }

  String? _crushPotentialLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestCrushCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.crush) {
        return languageCode == 'de'
            ? 'Das Potenzial liegt gerade weniger in einem eindeutigen Signal als darin, ob aus Aufmerksamkeit echte Bewegung wird. Das ist noch offen - aber es ist kein Nein.'
            : 'The potential here is less about a clear signal and more about whether attention turns into real movement. That is still open, but it is not a no.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _CrushCombo.a:
          return 'Das Potenzial liegt hier noch nicht in einem grossen Zeichen, sondern darin, ob aus Distanz zuerst Wiederholung werden kann. Mehr Kontakt wuerde mehr zeigen als jedes stille Nachdenken.';
        case _CrushCombo.b:
          return 'Das Potenzial ist real, aber es bleibt gebunden an einen klaren Moment. Sobald die widerspruechlichen Signale in eine eindeutige Richtung kippen, kann aus Unsicherheit schnell Dynamik werden.';
        case _CrushCombo.c:
          return 'Das Potenzial ist hier nicht klein. Zwischen euch ist bereits genug Resonanz da, damit aus Spannung etwas Konkretes werden kann, sobald du den inneren Rueckzug nicht mehr fuehren laesst.';
      }
    }

    switch (combo) {
      case _CrushCombo.a:
        return 'The potential here does not sit in one big sign yet. It sits in whether distance can first turn into repetition. More contact would reveal more than silent overthinking ever will.';
      case _CrushCombo.b:
        return 'The potential is real, but it is tied to one clear moment. Once those conflicting signals tip into something definite, uncertainty can turn into momentum quickly.';
      case _CrushCombo.c:
        return 'The potential here is not small. There is already enough resonance between you for something concrete to form, once you stop letting inner hesitation lead the situation.';
    }
  }

  String? _crushLockedHook({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestCrushCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.crush) {
        return languageCode == 'de'
            ? 'Gesperrt bleibt die tiefere Lesart, ob zwischen euch nur Projektion wirkt oder schon echte Gegenseitigkeit entsteht.'
            : 'What stays locked is the deeper read on whether what is between you is projection or already something mutual.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _CrushCombo.a:
          return 'Im gesperrten Teil liegt die genaue Lesart, wie aus kaum greifbarer Distanz ueberhaupt ein echter Einstieg werden koennte - ohne dich in Wunschdenken festzuhalten.';
        case _CrushCombo.b:
          return 'Im gesperrten Teil liegt die tiefere Lesart, welche Signale zwischen euch tragfaehig sind und an welchem Punkt du nicht weiter im Mehrdeutigen bleiben solltest.';
        case _CrushCombo.c:
          return 'Im gesperrten Teil liegt die klare Frage, was zwischen euch schon offen genug ist - und warum genau dein eigenes Zoegern gerade mehr blockiert als die Situation selbst.';
      }
    }

    switch (combo) {
      case _CrushCombo.a:
        return 'What stays locked is the precise read on how this can move from barely tangible distance into a real opening without trapping you in projection.';
      case _CrushCombo.b:
        return 'What stays locked is the deeper read on which signals between you are solid and the point where staying in ambiguity stops helping you.';
      case _CrushCombo.c:
        return 'What stays locked is the clear read on what is already open between you and why your own hesitation is blocking more than the situation itself.';
    }
  }

  _CrushCombo? _closestCrushCombo(SignalProfile profile) {
    final visibilityBand = profile.visibilityBand;
    final signalBand = profile.signalBand;
    final blockadeBand = profile.blockadeBand;
    if (visibilityBand == null || signalBand == null || blockadeBand == null) {
      return null;
    }

    var bestScore = -1;
    _CrushCombo? bestCombo;

    for (final combo in _CrushCombo.values) {
      final score = _scoreCrushCombo(
        combo: combo,
        visibilityBand: visibilityBand,
        signalBand: signalBand,
        blockadeBand: blockadeBand,
      );

      if (score > bestScore) {
        bestScore = score;
        bestCombo = combo;
      }
    }

    return bestCombo;
  }

  int _scoreCrushCombo({
    required _CrushCombo combo,
    required VisibilityBand visibilityBand,
    required SignalStrengthBand signalBand,
    required BlockadeBand blockadeBand,
  }) {
    switch (combo) {
      case _CrushCombo.a:
        return _matchVisibility(
              actual: visibilityBand,
              preferred: const [VisibilityBand.low],
            ) +
            _matchSignal(
              actual: signalBand,
              preferred: SignalStrengthBand.low,
            ) +
            _matchBlockade(
              actual: blockadeBand,
              preferred: BlockadeBand.distance,
            );
      case _CrushCombo.b:
        return _matchVisibility(
              actual: visibilityBand,
              preferred: const [VisibilityBand.mid, VisibilityBand.high],
            ) +
            _matchSignal(
              actual: signalBand,
              preferred: SignalStrengthBand.mid,
            ) +
            _matchBlockade(
              actual: blockadeBand,
              preferred: BlockadeBand.unclear,
            );
      case _CrushCombo.c:
        return _matchVisibility(
              actual: visibilityBand,
              preferred: const [VisibilityBand.high],
            ) +
            _matchSignal(
              actual: signalBand,
              preferred: SignalStrengthBand.high,
            ) +
            _matchBlockade(actual: blockadeBand, preferred: BlockadeBand.self);
    }
  }

  int _matchVisibility({
    required VisibilityBand actual,
    required List<VisibilityBand> preferred,
  }) {
    return preferred.contains(actual) ? 2 : 0;
  }

  int _matchSignal({
    required SignalStrengthBand actual,
    required SignalStrengthBand preferred,
  }) {
    return actual == preferred ? 2 : 0;
  }

  int _matchBlockade({
    required BlockadeBand actual,
    required BlockadeBand preferred,
  }) {
    return actual == preferred ? 2 : 0;
  }
}

enum _CrushCombo { a, b, c }
