enum SignalScoreBand { low, guarded, active, intense }

/// Skaliert ein Band auf einen Varianten-Index.
///
/// Vertrag: Varianten-Listen in den Template-JSONs sind ruhig→intensiv
/// geordnet. Bei 4 Varianten bekommt jedes Band eine eigene, bei 2 Varianten
/// teilen sich low/guarded Index 0 und active/intense Index 1.
int bandVariantIndex(SignalScoreBand band, int variantCount) {
  if (variantCount <= 1) {
    return 0;
  }

  return (band.index * variantCount) ~/ SignalScoreBand.values.length;
}

SignalScoreBand signalScoreBandFor(int score) {
  if (score <= 24) {
    return SignalScoreBand.low;
  }

  if (score <= 49) {
    return SignalScoreBand.guarded;
  }

  if (score <= 74) {
    return SignalScoreBand.active;
  }

  return SignalScoreBand.intense;
}
