import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/results/domain/signal_score_band.dart';

void main() {
  test('maps bands onto variant lists of any length', () {
    // 2 Varianten: low/guarded -> 0, active/intense -> 1 (wie bisheriges Verhalten)
    expect(bandVariantIndex(SignalScoreBand.low, 2), 0);
    expect(bandVariantIndex(SignalScoreBand.guarded, 2), 0);
    expect(bandVariantIndex(SignalScoreBand.active, 2), 1);
    expect(bandVariantIndex(SignalScoreBand.intense, 2), 1);

    // 3 Varianten
    expect(bandVariantIndex(SignalScoreBand.low, 3), 0);
    expect(bandVariantIndex(SignalScoreBand.guarded, 3), 0);
    expect(bandVariantIndex(SignalScoreBand.active, 3), 1);
    expect(bandVariantIndex(SignalScoreBand.intense, 3), 2);

    // 4 Varianten: jedes Band bekommt eine eigene
    expect(bandVariantIndex(SignalScoreBand.low, 4), 0);
    expect(bandVariantIndex(SignalScoreBand.guarded, 4), 1);
    expect(bandVariantIndex(SignalScoreBand.active, 4), 2);
    expect(bandVariantIndex(SignalScoreBand.intense, 4), 3);

    // Randfälle
    expect(bandVariantIndex(SignalScoreBand.intense, 1), 0);
    expect(bandVariantIndex(SignalScoreBand.intense, 0), 0);
  });
}
