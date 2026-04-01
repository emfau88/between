import '../../scanner/domain/relationship_type.dart';
import 'breakup_profile_bands.dart';
import 'crush_profile_bands.dart';
import 'relationship_profile_bands.dart';
import 'signal_profile.dart';
import 'signal_score_band.dart';
import 'situationship_profile_bands.dart';
import 'talking_stage_profile_bands.dart';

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

    final talkingStageLine = _talkingStageTensionLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (talkingStageLine != null) {
      return talkingStageLine;
    }

    final situationshipLine = _situationshipTensionLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (situationshipLine != null) {
      return situationshipLine;
    }

    final breakupLine = _breakupTensionLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (breakupLine != null) {
      return breakupLine;
    }

    final relationshipLine = _relationshipTensionLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (relationshipLine != null) {
      return relationshipLine;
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

    final talkingStageLine = _talkingStagePotentialLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (talkingStageLine != null) {
      return talkingStageLine;
    }

    final situationshipLine = _situationshipPotentialLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (situationshipLine != null) {
      return situationshipLine;
    }

    final breakupLine = _breakupPotentialLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (breakupLine != null) {
      return breakupLine;
    }

    final relationshipLine = _relationshipPotentialLine(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (relationshipLine != null) {
      return relationshipLine;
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

    final talkingStageLine = _talkingStageLockedHook(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (talkingStageLine != null) {
      return talkingStageLine;
    }

    final situationshipLine = _situationshipLockedHook(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (situationshipLine != null) {
      return situationshipLine;
    }

    final breakupLine = _breakupLockedHook(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (breakupLine != null) {
      return breakupLine;
    }

    final relationshipLine = _relationshipLockedHook(
      profile: profile,
      languageCode: languageCode,
      relationshipType: relationshipType,
    );
    if (relationshipLine != null) {
      return relationshipLine;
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

  String? _talkingStageTensionLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestTalkingStageCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.talkingStage) {
        return languageCode == 'de'
            ? 'Hier ist noch zu wenig Oberflaeche um die Dynamik klar zu lesen. Was zwischen euch entsteht, zeigt sich erst wenn mehr Kontinuitaet da ist.'
            : 'There is not yet enough surface here to read the dynamic clearly. What forms between you will only show once there is more consistency.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _TalkingStageCombo.a:
          return 'Du haeltst das am Laufen - aber der Kontakt bricht immer wieder ab. Das ist kein Zufall. Wenn Interesse wirklich da waere, wuerde sich das anders anfuehlen. Du investierst in etwas das noch keine eigene Energie hat. Das kann sich aendern - aber nicht solange nur du es am Leben erhaeltst.';
        case _TalkingStageCombo.b:
          return 'Ihr bewegt euch aufeinander zu - aber nicht gleichmaessig. Das erzeugt genau die Unsicherheit die dich beschaeftigt. Das Problem ist nicht Desinteresse. Es ist ein Rhythmus, der nie klar wird - Interesse, dann Abstand. Solange dieser Rhythmus nicht kippt, bleibt ihr genau hier. Einen Moment der Eindeutigkeit braucht es - von dir oder von ihr.';
        case _TalkingStageCombo.c:
          return 'Die andere Person investiert - und das spuerst du. Der Kontakt ist stabil, das Interesse wirkt echt. Die Frage ist nicht ob sie interessiert ist. Die Frage ist was dich davon abhaelt, das anzunehmen.';
      }
    }

    switch (combo) {
      case _TalkingStageCombo.a:
        return 'You are keeping this going - but the contact keeps breaking off. That is not random. If the interest were really there, it would feel different. You are investing in something that has no energy of its own yet. That can change - but not as long as you are the only one keeping it alive.';
      case _TalkingStageCombo.b:
        return 'You are moving toward each other - but not evenly. That is exactly what creates the uncertainty that weighs on you. The problem is not disinterest. It is a rhythm that never becomes clear - interest, then distance. As long as that rhythm does not shift, you stay right here. A moment of clarity is needed - from you or from them.';
      case _TalkingStageCombo.c:
        return 'The other person is investing - and you can feel it. The contact is stable, the interest feels genuine. The question is not whether they are interested. The question is what is stopping you from accepting that.';
    }
  }

  String? _talkingStagePotentialLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestTalkingStageCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.talkingStage) {
        return languageCode == 'de'
            ? 'Das Potenzial liegt gerade weniger in Signalen als darin, ob aus gelegentlichem Kontakt etwas Verlaessliches wird.'
            : 'The potential here is less about signals and more about whether occasional contact becomes something reliable.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _TalkingStageCombo.a:
          return 'Das Potenzial liegt nicht in einem grossen Zeichen, sondern darin ob aus Distanz zuerst Verlaesslichkeit werden kann. Mehr Kontinuitaet wuerde mehr zeigen als jedes stille Abwarten.';
        case _TalkingStageCombo.b:
          return 'Das Potenzial ist real - aber es bleibt gebunden an einen klaren Moment. Sobald der Rhythmus kippt und Verlaesslichkeit entsteht, kann aus Unsicherheit schnell echte Dynamik werden.';
        case _TalkingStageCombo.c:
          return 'Das Potenzial ist hier nicht klein. Die Grundlage ist bereits da - was fehlt ist nicht Interesse, sondern dein naechster Schritt.';
      }
    }

    switch (combo) {
      case _TalkingStageCombo.a:
        return 'The potential is not in one big gesture but in whether distance can first become reliability. More consistency would reveal more than quiet waiting ever will.';
      case _TalkingStageCombo.b:
        return 'The potential is real - but it depends on one clear moment. Once the rhythm shifts and reliability forms, uncertainty can turn into real momentum quickly.';
      case _TalkingStageCombo.c:
        return 'The potential here is not small. The foundation is already there - what is missing is not interest but your next move.';
    }
  }

  String? _talkingStageLockedHook({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestTalkingStageCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.talkingStage) {
        return languageCode == 'de'
            ? 'Gesperrt bleibt die Lesart, ob das Interesse auf beiden Seiten traegt - oder nur auf einer.'
            : 'What stays locked is the read on whether the interest holds on both sides - or only one.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _TalkingStageCombo.a:
          return 'Gesperrt bleibt die genaue Lesart, ob das Interesse real ist - oder ob du gerade vor allem in eine Hoffnung investierst.';
        case _TalkingStageCombo.b:
          return 'Gesperrt bleibt die tiefere Lesart, welche Signale zwischen euch tragfaehig sind - und ab wann Abwarten aufhoert zu helfen.';
        case _TalkingStageCombo.c:
          return 'Gesperrt bleibt die klare Frage, was dich genau bremst - und ob das an ihr liegt oder an dir.';
      }
    }

    switch (combo) {
      case _TalkingStageCombo.a:
        return 'What stays locked is the precise read on whether the interest is real - or whether you are mostly investing in a hope.';
      case _TalkingStageCombo.b:
        return 'What stays locked is the deeper read on which signals between you are solid - and the point where waiting stops helping.';
      case _TalkingStageCombo.c:
        return 'What stays locked is the clear read on what is holding you back - and whether that comes from them or from you.';
    }
  }

  _TalkingStageCombo? _closestTalkingStageCombo(SignalProfile profile) {
    final initiativeBand = profile.initiativeBand;
    final consistencyBand = profile.consistencyBand;
    final blockadeBand = profile.talkingStageBlockadeBand;
    if (initiativeBand == null ||
        consistencyBand == null ||
        blockadeBand == null) {
      return null;
    }

    if (initiativeBand == InitiativeBand.me &&
        consistencyBand == ConsistencyBand.breaking &&
        blockadeBand == TalkingStageBlockadeBand.unclear) {
      return _TalkingStageCombo.a;
    }

    if (initiativeBand == InitiativeBand.equal &&
        consistencyBand == ConsistencyBand.waves &&
        blockadeBand == TalkingStageBlockadeBand.unclear) {
      return _TalkingStageCombo.b;
    }

    if (initiativeBand == InitiativeBand.them &&
        consistencyBand == ConsistencyBand.stable &&
        (blockadeBand == TalkingStageBlockadeBand.tooEarly ||
            blockadeBand == TalkingStageBlockadeBand.distanced)) {
      return _TalkingStageCombo.c;
    }

    return null;
  }

  String? _situationshipTensionLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestSituationshipCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.situationship) {
        return languageCode == 'de'
            ? 'Hier gibt es Naehe ohne Klarheit - und genau das erzeugt die Spannung die schwer greifbar ist.'
            : 'There is closeness here without clarity - and that is exactly what creates the tension that is hard to grasp.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _SituationshipCombo.a:
          return 'Ihr habt nie klar ausgesprochen was das hier ist - aber genau das haelt es am Leben. Die andere Person muss sich nicht festlegen, und du bleibst trotzdem. Du investierst mehr, auch emotional. Und genau das macht es so schwer, es loszulassen. Diese Situation gibt dir gerade genug Naehe um zu bleiben - aber nicht genug Klarheit um dich sicher zu fuehlen. Und genau so bleibt sie stehen.';
        case _SituationshipCombo.b:
          return 'Zwischen euch wurde vieles angedeutet, aber nie wirklich benannt. Ihr bewegt euch umeinander herum ohne dass jemand den Schritt nach vorne macht. Das Gleichgewicht fuehlt sich stabil an - aber genau deshalb passiert nichts. Ihr haltet beide eine Version aufrecht die funktioniert - solange niemand fragt was sie eigentlich bedeutet.';
        case _SituationshipCombo.c:
          return 'Ihr wisst beide was zwischen euch ist - auch wenn ihr es nicht aussprecht. Die Verbindung ist da, und sie ist spuerbar. Die andere Person investiert - vielleicht mehr als du gerade zurueckgeben kannst. Das hier koennte sich entwickeln. Aber nicht solange du es in diesem Zwischenzustand haeltst - bewusst oder nicht.';
      }
    }

    switch (combo) {
      case _SituationshipCombo.a:
        return 'You have never clearly named what this is - and that is exactly what keeps it alive. The other person does not have to commit, and you stay anyway. You are investing more, emotionally too. And that is exactly what makes it so hard to let go. This situation is giving you just enough closeness to stay - but not enough clarity to feel secure. And that is exactly how it stays.';
      case _SituationshipCombo.b:
        return 'A lot has been hinted between you, but never really named. You circle each other without anyone taking the step forward. The balance feels stable - but that is exactly why nothing moves. You are both maintaining a version that works - as long as nobody asks what it actually means.';
      case _SituationshipCombo.c:
        return 'You both know what is between you - even without saying it. The connection is there, and it is felt. The other person is investing - maybe more than you can give back right now. This could develop. But not as long as you are keeping it in this in-between state - deliberately or not.';
    }
  }

  String? _situationshipPotentialLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestSituationshipCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.situationship) {
        return languageCode == 'de'
            ? 'Das Potenzial liegt weniger in der Verbindung selbst als darin, ob jemand den Mut hat sie zu benennen.'
            : 'The potential is less about the connection itself and more about whether someone has the courage to name it.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _SituationshipCombo.a:
          return 'Das Potenzial ist real - aber solange es keinen Namen hat, bleibt es gebunden. Nicht weil die Verbindung fehlt, sondern weil Klarheit fehlt.';
        case _SituationshipCombo.b:
          return 'Das Potenzial ist da - aber es wartet auf einen Moment der Benennung. Sobald einer von euch ausspricht was beide wissen, veraendert sich die Dynamik sofort.';
        case _SituationshipCombo.c:
          return 'Das Potenzial hier ist nicht klein. Die Verbindung traegt bereits - was fehlt ist nicht Gefuehl, sondern Entscheidung.';
      }
    }

    switch (combo) {
      case _SituationshipCombo.a:
        return 'The potential is real - but without a name it stays bound. Not because the connection is missing, but because clarity is.';
      case _SituationshipCombo.b:
        return 'The potential is there - but it is waiting for a moment of naming. The moment one of you says what both already know, the dynamic shifts immediately.';
      case _SituationshipCombo.c:
        return 'The potential here is not small. The connection already holds - what is missing is not feeling, but decision.';
    }
  }

  String? _situationshipLockedHook({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestSituationshipCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.situationship) {
        return languageCode == 'de'
            ? 'Gesperrt bleibt die Frage, ob das was zwischen euch ist wachsen kann - oder nur solange funktioniert wie es unbenannt bleibt.'
            : 'What stays locked is whether what is between you can grow - or only works as long as it stays unnamed.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _SituationshipCombo.a:
          return 'Gesperrt bleibt die tiefere Lesart, was die andere Person wirklich haelt - Zuneigung, Bequemlichkeit, oder beides.';
        case _SituationshipCombo.b:
          return 'Gesperrt bleibt die Frage, wer von euch den ersten klaren Schritt machen wird - und was passiert wenn keiner es tut.';
        case _SituationshipCombo.c:
          return 'Gesperrt bleibt die klare Lesart, was dich in diesem Zwischenzustand haelt - und ob du bereit waerst, das zu aendern.';
      }
    }

    switch (combo) {
      case _SituationshipCombo.a:
        return 'What stays locked is the deeper read on what is really keeping the other person here - affection, convenience, or both.';
      case _SituationshipCombo.b:
        return 'What stays locked is the question of who between you will take the first clear step - and what happens if neither of you does.';
      case _SituationshipCombo.c:
        return 'What stays locked is the clear read on what is keeping you in this in-between - and whether you would be ready to change that.';
    }
  }

  _SituationshipCombo? _closestSituationshipCombo(SignalProfile profile) {
    final clarityBand = profile.clarityBand;
    final avoidanceBand = profile.avoidanceBand;
    final balanceBand = profile.balanceBand;
    if (clarityBand == null || avoidanceBand == null || balanceBand == null) {
      return null;
    }

    if (clarityBand == ClarityBand.none &&
        avoidanceBand == AvoidanceBand.them &&
        balanceBand == BalanceBand.meMore) {
      return _SituationshipCombo.a;
    }

    if (clarityBand == ClarityBand.hinted &&
        avoidanceBand == AvoidanceBand.both &&
        balanceBand == BalanceBand.equal) {
      return _SituationshipCombo.b;
    }

    if (clarityBand == ClarityBand.known &&
        avoidanceBand == AvoidanceBand.me &&
        balanceBand == BalanceBand.themMore) {
      return _SituationshipCombo.c;
    }

    return null;
  }

  String? _breakupTensionLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestBreakupCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.breakupEx) {
        return languageCode == 'de'
            ? 'Hier ist noch zu viel offen um die Dynamik klar einzuordnen. Was zwischen euch wirklich steht zeigt sich erst wenn mehr Klarheit ueber den eigenen Stand da ist.'
            : 'There is still too much open here to read the dynamic clearly. What is really between you will only become readable once there is more clarity about where you actually stand.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _BreakupCombo.a:
          return 'Die Verbindung wurde nicht von dir beendet - und genau das spuerst du noch. Es gibt keinen Kontakt mehr, aber das bedeutet nicht, dass es abgeschlossen ist. Die Gefuehle sind noch da. Nicht als Erinnerung - sondern als etwas, das noch zieht. Du versuchst loszulassen, waehrend ein Teil von dir noch festhaelt. Und genau das haelt dich in dieser Verbindung - auch ohne sie.';
        case _BreakupCombo.b:
          return 'Ihr habt euch getrennt - aber nicht wirklich geloest. Der Kontakt bricht ab und kommt wieder zurueck. Genau genug, um nichts klar zu machen. Es gibt nichts Offensichtliches mehr zu klaeren - und trotzdem fuehlt es sich nicht abgeschlossen an. Das hier endet nicht von selbst - es wartet darauf, dass einer von euch eine echte Entscheidung trifft.';
        case _BreakupCombo.c:
          return 'Du hast die Entscheidung getroffen, die Verbindung zu beenden. Und trotzdem gibt es noch etwas, das nicht geklaert ist. Der Konflikt steht noch im Raum, aber emotional bewegst du dich bereits weg davon. Du bist weiter als die Situation. Und genau deshalb fuehlt sich der Rest noch schwer an - weil er nicht mehr zu dir passt.';
      }
    }

    switch (combo) {
      case _BreakupCombo.a:
        return 'This connection was not ended by you - and you can still feel that. There may be no contact anymore, but that does not mean it is closed. The feelings are still there. Not as memory - but as something that still pulls. You are trying to let go while part of you is still holding on. And that is what keeps you in this connection - even without it.';
      case _BreakupCombo.b:
        return 'You separated - but never really resolved anything. Contact breaks off and comes back. Just enough to keep nothing clear. There is nothing obvious left to settle - and still it does not feel finished. This does not end on its own - it is waiting for one of you to make a real decision.';
      case _BreakupCombo.c:
        return 'You made the decision to end this. And still there is something unresolved. The conflict is still in the room, but emotionally you are already moving away from it. You are further along than the situation. And that is exactly why what remains feels heavy - because it no longer fits where you are.';
    }
  }

  String? _breakupPotentialLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestBreakupCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.breakupEx) {
        return languageCode == 'de'
            ? 'Hier ist noch zu viel offen um die Dynamik klar einzuordnen. Was zwischen euch wirklich steht zeigt sich erst wenn mehr Klarheit ueber den eigenen Stand da ist.'
            : 'There is still too much open here to read the dynamic clearly. What is really between you will only become readable once there is more clarity about where you actually stand.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _BreakupCombo.a:
          return 'Das Potenzial liegt hier nicht in einer Rueckkehr, sondern darin ob du den Unterschied erkennst zwischen dem was war und dem was du dir gerade vorstellst.';
        case _BreakupCombo.b:
          return 'Das Potenzial liegt weniger in der Frage ob ihr zurueckkommt, als darin ob ihr beide ehrlich seid was ihr eigentlich wollt.';
        case _BreakupCombo.c:
          return 'Das Potenzial liegt hier nicht in einer Rueckkehr. Es liegt darin, den offenen Teil abzuschliessen - ohne dich daran festzuhalten.';
      }
    }

    switch (combo) {
      case _BreakupCombo.a:
        return 'The potential here is not about returning. It is about whether you can see the difference between what was and what you are imagining right now.';
      case _BreakupCombo.b:
        return 'The potential is less about whether you come back together and more about whether both of you are honest about what you actually want.';
      case _BreakupCombo.c:
        return 'The potential here is not in returning. It is in closing the open part - without holding onto it.';
    }
  }

  String? _breakupLockedHook({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestBreakupCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.breakupEx) {
        return languageCode == 'de'
            ? 'Hier ist noch zu viel offen um die Dynamik klar einzuordnen. Was zwischen euch wirklich steht zeigt sich erst wenn mehr Klarheit ueber den eigenen Stand da ist.'
            : 'There is still too much open here to read the dynamic clearly. What is really between you will only become readable once there is more clarity about where you actually stand.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _BreakupCombo.a:
          return 'Gesperrt bleibt die tiefere Lesart, ob das was dich haelt echte Verbindung ist - oder vor allem der Schmerz ueber das Ende.';
        case _BreakupCombo.b:
          return 'Gesperrt bleibt die Lesart, wer von euch den naechsten Schritt wirklich machen will - und wer gerade nur wartet.';
        case _BreakupCombo.c:
          return 'Gesperrt bleibt die genaue Lesart, was dich der ungeloeste Konflikt noch kostet - und ob ein klareres Ende moeglich waere.';
      }
    }

    switch (combo) {
      case _BreakupCombo.a:
        return 'What stays locked is the deeper read on whether what is holding you here is real connection - or mostly the pain of how it ended.';
      case _BreakupCombo.b:
        return 'What stays locked is the read on who between you actually wants to take the next step - and who is just waiting.';
      case _BreakupCombo.c:
        return 'What stays locked is the precise read on what the unresolved conflict is still costing you - and whether a cleaner ending is possible.';
    }
  }

  _BreakupCombo? _closestBreakupCombo(SignalProfile profile) {
    final initiativeBand = profile.breakupInitiativeBand;
    final emotionalBand = profile.breakupEmotionalBand;
    final unresolvedBand = profile.breakupUnresolvedBand;
    if (initiativeBand == null ||
        emotionalBand == null ||
        unresolvedBand == null) {
      return null;
    }

    if (initiativeBand == BreakupInitiativeBand.them &&
        emotionalBand == BreakupEmotionalBand.wantBack &&
        unresolvedBand == BreakupUnresolvedBand.feelings) {
      return _BreakupCombo.a;
    }

    if (initiativeBand == BreakupInitiativeBand.mutual &&
        emotionalBand == BreakupEmotionalBand.torn &&
        unresolvedBand == BreakupUnresolvedBand.closed) {
      return _BreakupCombo.b;
    }

    if (initiativeBand == BreakupInitiativeBand.me &&
        emotionalBand == BreakupEmotionalBand.moving &&
        unresolvedBand == BreakupUnresolvedBand.conflict) {
      return _BreakupCombo.c;
    }

    return null;
  }

  String? _relationshipTensionLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestRelationshipCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.relationship) {
        return languageCode == 'de'
            ? 'Hier ist noch zu wenig Signal um die Dynamik klar einzulesen. Was zwischen euch wirklich wirkt zeigt sich deutlicher wenn mehr Kontext da ist.'
            : 'There is not yet enough signal here to read the dynamic clearly. What is really at work between you will show more clearly with more context.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _RelationshipCombo.a:
          return 'Zwischen euch ist noch Substanz. Es hat sich nicht viel veraendert - und das was da ist traegt euch durch den Alltag. Konflikte werden nicht vermieden, sondern angesprochen. Genau das haelt die Verbindung lebendig, statt sie langsam auszuhoehlen. Das hier funktioniert nicht zufaellig. Es funktioniert, weil ihr beide noch investiert. Und genau deshalb hat es Zukunft.';
        case _RelationshipCombo.b:
          return 'Ihr habt euch nicht ploetzlich verloren - ihr seid langsam auseinandergerutscht. Nichts Dramatisches, aber genug dass es sich nicht mehr stabil anfuehlt. Konflikte werden eher umgangen als geklaert. Dadurch bleibt alles ruhig an der Oberflaeche - und unklar darunter. Das kippt nicht von allein zurueck. Entweder ihr sprecht es aus - oder es driftet weiter auseinander.';
        case _RelationshipCombo.c:
          return 'Zwischen euch ist spuerbar Druck. Die Spannungen sind nicht mehr punktuell - sie gehoeren inzwischen zur Dynamik. Konflikte loesen sich nicht, sie ziehen sich. Und gleichzeitig waechst die Distanz. Das hier ist nicht mehr nur eine Phase. Wenn sich nichts Grundlegendes aendert, entwickelt sich die Beziehung in Richtung Ende.';
      }
    }

    switch (combo) {
      case _RelationshipCombo.a:
        return 'There is still substance between you. Not much has changed - and what is there carries you through daily life. Conflicts are not avoided, they are addressed. That is exactly what keeps the connection alive instead of slowly hollowing it out. This is not working by accident. It works because you are both still investing. And that is exactly why it has a future.';
      case _RelationshipCombo.b:
        return 'You did not lose each other suddenly - you slid apart slowly. Nothing dramatic, but enough that it no longer feels stable. Conflicts are worked around rather than resolved. That keeps everything calm on the surface - and unclear underneath. This does not tip back on its own. Either you name it - or it keeps drifting.';
      case _RelationshipCombo.c:
        return 'There is visible pressure between you. The tensions are no longer isolated - they have become part of the dynamic. Conflicts do not resolve, they linger. And at the same time the distance grows. This is no longer just a phase. If nothing fundamental changes, this relationship is developing toward an ending.';
    }
  }

  String? _relationshipPotentialLine({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestRelationshipCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.relationship) {
        return languageCode == 'de'
            ? 'Hier ist noch zu wenig Signal um die Dynamik klar einzulesen. Was zwischen euch wirklich wirkt zeigt sich deutlicher wenn mehr Kontext da ist.'
            : 'There is not yet enough signal here to read the dynamic clearly. What is really at work between you will show more clearly with more context.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _RelationshipCombo.a:
          return 'Das Potenzial liegt nicht in einer Veraenderung, sondern darin was ihr bereits aufgebaut habt. Das ist mehr als die meisten.';
        case _RelationshipCombo.b:
          return 'Das Potenzial liegt noch da - aber es braucht einen Moment in dem beide ehrlich sind ueber was sich veraendert hat. Das ist unangenehm. Und notwendig.';
        case _RelationshipCombo.c:
          return 'Das Potenzial liegt nicht in der Hoffnung dass es sich von selbst loest. Es liegt darin ob einer von euch den Mut hat direkt auszusprechen was gerade wirklich passiert.';
      }
    }

    switch (combo) {
      case _RelationshipCombo.a:
        return 'The potential is not in change. It is in what you have already built. That is more than most.';
      case _RelationshipCombo.b:
        return 'The potential is still there - but it needs a moment where both of you are honest about what has changed. That is uncomfortable. And necessary.';
      case _RelationshipCombo.c:
        return 'The potential is not in hoping it resolves itself. It is in whether one of you has the courage to say directly what is actually happening right now.';
    }
  }

  String? _relationshipLockedHook({
    required SignalProfile profile,
    required String languageCode,
    RelationshipType? relationshipType,
  }) {
    final combo = _closestRelationshipCombo(profile);
    if (combo == null) {
      if (relationshipType == RelationshipType.relationship) {
        return languageCode == 'de'
            ? 'Hier ist noch zu wenig Signal um die Dynamik klar einzulesen. Was zwischen euch wirklich wirkt zeigt sich deutlicher wenn mehr Kontext da ist.'
            : 'There is not yet enough signal here to read the dynamic clearly. What is really at work between you will show more clearly with more context.';
      }

      return null;
    }

    if (languageCode == 'de') {
      switch (combo) {
        case _RelationshipCombo.a:
          return 'Gesperrt bleibt die tiefere Lesart, welche Dynamiken eure Stabilitaet tragen - und wo noch stilles Wachstumspotenzial liegt.';
        case _RelationshipCombo.b:
          return 'Gesperrt bleibt die tiefere Lesart, was genau sich veraendert hat - und ob beide bereit waeren das anzusprechen.';
        case _RelationshipCombo.c:
          return 'Gesperrt bleibt die genaue Lesart, was die Spannung wirklich antreibt - und ob die Verbindung das noch tragen kann.';
      }
    }

    switch (combo) {
      case _RelationshipCombo.a:
        return 'What stays locked is the deeper read on which dynamics are carrying your stability - and where quiet growth potential still exists.';
      case _RelationshipCombo.b:
        return 'What stays locked is the deeper read on what exactly has shifted - and whether both of you would be ready to name it.';
      case _RelationshipCombo.c:
        return 'What stays locked is the precise read on what is really driving the tension - and whether the connection can still hold it.';
    }
  }

  _RelationshipCombo? _closestRelationshipCombo(SignalProfile profile) {
    final stabilityBand = profile.stabilityBand;
    final conflictBand = profile.conflictBand;
    final closenessBand = profile.closenessBand;
    if (stabilityBand == null ||
        conflictBand == null ||
        closenessBand == null) {
      return null;
    }

    if (stabilityBand == StabilityBand.stable &&
        conflictBand == ConflictBand.addressed &&
        closenessBand == ClosenessBand.close) {
      return _RelationshipCombo.a;
    }

    if (stabilityBand == StabilityBand.drifted &&
        conflictBand == ConflictBand.avoided &&
        closenessBand == ClosenessBand.fluctuating) {
      return _RelationshipCombo.b;
    }

    if (stabilityBand == StabilityBand.tensions &&
        conflictBand == ConflictBand.escalating &&
        closenessBand == ClosenessBand.distant) {
      return _RelationshipCombo.c;
    }

    return null;
  }
}

enum _CrushCombo { a, b, c }

enum _TalkingStageCombo { a, b, c }

enum _SituationshipCombo { a, b, c }

enum _BreakupCombo { a, b, c }

enum _RelationshipCombo { a, b, c }
