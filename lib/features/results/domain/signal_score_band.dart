enum SignalScoreBand { low, guarded, active, intense }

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
