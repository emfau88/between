import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class HiddenImbalanceGenerator {
  const HiddenImbalanceGenerator();

  PremiumInsightSection generate({
    required SignalProfile profile,
    required String languageCode,
  }) {
    final imbalanceHeavy = profile.imbalanceBand == SignalScoreBand.intense;

    if (languageCode == 'de') {
      return PremiumInsightSection(
        title: 'Verdeckte Schieflage',
        body: imbalanceHeavy
            ? 'Das eigentliche Ungleichgewicht wirkt emotional: Eine Person investiert innerlich mehr, waehrend die andere sich mehr Bewegungsraum offenhaelt. Dadurch fuehlt sich dieselbe Verbindung fuer euch nicht gleich sicher an.'
            : 'Die Schieflage zeigt sich eher verdeckt als dramatisch. Eine Person wirkt vorsichtiger, die andere emotional angezogener, was leicht zu Missverstaendnissen ueber Intensitaet und Absicht fuehrt.',
      );
    }

    return PremiumInsightSection(
      title: 'Hidden imbalance',
      body: imbalanceHeavy
          ? 'The deeper imbalance looks emotional: one person is investing more internally while the other keeps more room to move. That makes the same connection feel unevenly safe to each of you.'
          : 'The imbalance shows up more quietly than dramatically. One person seems more cautious while the other is more pulled in, which can distort how intensity and intention get interpreted.',
    );
  }
}
