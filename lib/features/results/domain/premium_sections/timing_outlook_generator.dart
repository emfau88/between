import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class TimingOutlookGenerator {
  const TimingOutlookGenerator();

  PremiumInsightSection generate({
    required SignalProfile profile,
    required String languageCode,
  }) {
    final forwardPull =
        profile.futurePullBand.index >= SignalScoreBand.active.index;

    if (languageCode == 'de') {
      return PremiumInsightSection(
        title: 'Timing und Ausblick',
        body: forwardPull
            ? 'Kurzfristig wirkt diese Verbindung nicht abgeschlossen. Es gibt genug Zug nach vorne, dass weitere Bewegung wahrscheinlich ist, aber der Verlauf haengt davon ab, ob Unsicherheit frueh geklaert oder weiter aufgeschoben wird.'
            : 'Der Ausblick wirkt verhalten, nicht aussichtslos. Diese Verbindung braucht mehr Klarheit als Intensitaet, sonst bleibt sie in einer Schleife aus Hoffnung und offenem Interpretieren stecken.',
      );
    }

    return PremiumInsightSection(
      title: 'Timing and outlook',
      body: forwardPull
          ? 'In the near term, this connection does not look finished. There is enough pull to suggest further movement, but the direction depends on whether uncertainty gets clarified early or postponed again.'
          : 'The outlook feels restrained rather than hopeless. This connection needs more clarity than intensity, otherwise it risks getting stuck in a loop of hope and open interpretation.',
    );
  }
}
