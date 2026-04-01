import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';

class CoreDynamicGenerator {
  const CoreDynamicGenerator();

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final names = '${input.personAName} and ${input.personBName}';

    if (languageCode == 'de') {
      final body = profile.tensionBand.index >= SignalScoreBand.active.index
          ? 'Zwischen ${input.personAName} und ${input.personBName} liegt nicht nur Anziehung, sondern auch eine spuerbare innere Unruhe. Die Verbindung wirkt emotional relevant, aber sie bleibt schwer kontrollierbar, sobald Erwartungen, Timing oder unausgesprochene Absichten ins Spiel kommen.'
          : 'Zwischen ${input.personAName} und ${input.personBName} wirkt die Dynamik warm, aber nicht einfach. Die Verbindung baut eher ueber kleine emotionale Signale auf als ueber klare Sicherheit, wodurch sich Naehe und Unsicherheit gleichzeitig verstaerken koennen.';

      return PremiumInsightSection(title: 'Kerndynamik', body: body);
    }

    final body = profile.tensionBand.index >= SignalScoreBand.active.index
        ? 'Between $names there is not just attraction but a steady inner restlessness. The connection feels emotionally important, yet it becomes harder to control once expectations, timing, or unspoken intentions enter the picture.'
        : 'Between $names the dynamic feels warm but not simple. The bond builds through small emotional signals more than obvious certainty, which can make closeness and uncertainty rise at the same time.';

    return PremiumInsightSection(title: 'Core dynamic', body: body);
  }
}
