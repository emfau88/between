import 'signal_profile.dart';
import 'signal_score_band.dart';

class TeaserLineGenerators {
  const TeaserLineGenerators();

  String tensionLine({
    required SignalProfile profile,
    required String languageCode,
  }) {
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
  }) {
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
  }) {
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
}
