import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class AttractionGlueGenerator {
  const AttractionGlueGenerator();

  PremiumInsightSection generate({
    required SignalProfile profile,
    required String languageCode,
  }) {
    final strongGlue =
        profile.attractionBand.index >= SignalScoreBand.active.index &&
        profile.futurePullBand.index >= SignalScoreBand.active.index;

    if (languageCode == 'de') {
      return PremiumInsightSection(
        title: 'Was euch zusammenzieht',
        body: strongGlue
            ? 'Die eigentliche Zugkraft liegt hier nicht nur im Interesse, sondern in einem Gefuehl von Wiedererkennung. Diese Verbindung wirkt emotional schwer loszulassen, weil Anziehung und Zukunftszug gleichzeitig aktiv sind.'
            : 'Die Verbindung haelt sich eher ueber feine Resonanz als ueber grosse Dramatik. Gerade kleinere Momente von Aufmerksamkeit, Rueckzug und erneuter Naehe erzeugen das Gefuehl, dass hier noch etwas offen ist.',
      );
    }

    return PremiumInsightSection(
      title: 'What pulls you together',
      body: strongGlue
          ? 'The real glue here is not just interest but a sense of recognition. This connection is hard to dismiss because attraction and future pull are both active at the same time.'
          : 'The connection holds more through subtle resonance than obvious drama. Small cycles of attention, distance, and renewed closeness create the sense that something here is still unfinished.',
    );
  }
}
