import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class FrictionGenerator {
  const FrictionGenerator();

  PremiumInsightSection generate({
    required SignalProfile profile,
    required String languageCode,
  }) {
    final trustHeavy =
        profile.trustFrictionBand.index >= SignalScoreBand.active.index;

    if (languageCode == 'de') {
      return PremiumInsightSection(
        title: 'Was Reibung erzeugt',
        body: trustHeavy
            ? 'Die staerkste Reibung entsteht hier nicht aus offenem Konflikt, sondern aus Unsicherheit ueber Verlaesslichkeit. Sobald Signale schwanken oder Rueckmeldung ausbleibt, kippt die Verbindung schnell in Anspannung.'
            : 'Die Reibung liegt eher in Tempo und Erwartung als in direkter Ablehnung. Einer von euch scheint emotional schneller zu lesen, was zwischen euch passiert, als die Verbindung gerade stabil tragen kann.',
      );
    }

    return PremiumInsightSection(
      title: 'What creates friction',
      body: trustHeavy
          ? 'The strongest friction here does not come from open conflict but from uncertainty around reliability. As soon as signals fluctuate or reassurance drops, the connection tilts into tension.'
          : 'The friction sits more in pace and expectation than in direct rejection. One of you seems to read the emotional meaning of this connection faster than the dynamic can currently hold.',
    );
  }
}
