import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class GuidanceSummaryGenerator {
  const GuidanceSummaryGenerator();

  PremiumInsightSection generateGuidance({
    required SignalProfile profile,
    required String languageCode,
  }) {
    final highTension =
        profile.tensionBand.index >= SignalScoreBand.active.index;

    if (languageCode == 'de') {
      return PremiumInsightSection(
        title: 'Guidance',
        body: highTension
            ? 'Der naechste gute Schritt ist nicht mehr Analyse, sondern ein klarer Test auf Gegenseitigkeit. Achte darauf, ob Worte, Tempo und Verhalten wirklich zusammenpassen.'
            : 'Die beste Guidance liegt hier in ruhiger Beobachtung statt vorschneller Festlegung. Gib der Verbindung Raum, aber nicht ohne auf Konsistenz und emotionale Gegenseitigkeit zu achten.',
      );
    }

    return PremiumInsightSection(
      title: 'Guidance',
      body: highTension
          ? 'The best next step is not more analysis but a clear test of mutuality. Pay attention to whether words, pace, and behavior actually line up.'
          : 'The most useful guidance here is calm observation instead of premature certainty. Give the connection room, but not without watching for consistency and emotional reciprocity.',
    );
  }

  PremiumInsightSection generateRedGreenSummary({
    required SignalProfile profile,
    required String languageCode,
  }) {
    final redFlag =
        profile.trustFrictionBand.index >= SignalScoreBand.active.index
        ? languageCode == 'de'
              ? 'Red Flag: Unsicherheit ueber Verlaesslichkeit koennte die Dynamik schneller belasten, als es von aussen sichtbar ist.'
              : 'Red flag: uncertainty around reliability may strain the connection faster than it appears from the outside.'
        : languageCode == 'de'
        ? 'Red Flag: Unklare Rollen und unausgesprochene Erwartungen koennen stille Distanz erzeugen.'
        : 'Red flag: unclear roles and unspoken expectations can create quiet distance.';

    final greenFlag =
        profile.attractionBand.index >= SignalScoreBand.active.index
        ? languageCode == 'de'
              ? 'Green Flag: Die emotionale Zugkraft ist echt genug, dass ehrliche Klarheit hier Wirkung haette.'
              : 'Green flag: the emotional pull is real enough that honest clarity could still move this forward.'
        : languageCode == 'de'
        ? 'Green Flag: Die Verbindung ist sensibel genug, dass kleine klare Signale einen grossen Unterschied machen koennen.'
        : 'Green flag: the connection is sensitive enough that small clear signals could make a meaningful difference.';

    return PremiumInsightSection(
      title: languageCode == 'de'
          ? 'Red / Green Summary'
          : 'Red / Green summary',
      body: '$redFlag\n\n$greenFlag',
    );
  }
}
