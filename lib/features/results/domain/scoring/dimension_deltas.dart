/// Additive Beiträge zu den sechs Score-Dimensionen.
///
/// Standardwert 0 pro Dimension, damit Gewichtstabellen nur die
/// tatsächlich beeinflussten Dimensionen nennen müssen.
class DimensionDeltas {
  const DimensionDeltas({
    this.attraction = 0,
    this.emotionalAlignment = 0,
    this.tension = 0,
    this.trustFriction = 0,
    this.futurePull = 0,
    this.imbalance = 0,
  });

  static const zero = DimensionDeltas();

  final int attraction;
  final int emotionalAlignment;
  final int tension;
  final int trustFriction;
  final int futurePull;
  final int imbalance;

  DimensionDeltas operator +(DimensionDeltas other) {
    return DimensionDeltas(
      attraction: attraction + other.attraction,
      emotionalAlignment: emotionalAlignment + other.emotionalAlignment,
      tension: tension + other.tension,
      trustFriction: trustFriction + other.trustFriction,
      futurePull: futurePull + other.futurePull,
      imbalance: imbalance + other.imbalance,
    );
  }
}
