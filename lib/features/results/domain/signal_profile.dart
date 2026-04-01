import 'signal_score_band.dart';

class SignalProfile {
  const SignalProfile({
    required this.seed,
    required this.generatorVersion,
    required this.attraction,
    required this.emotionalAlignment,
    required this.tension,
    required this.trustFriction,
    required this.futurePull,
    required this.imbalance,
  });

  final int seed;
  final String generatorVersion;
  final int attraction;
  final int emotionalAlignment;
  final int tension;
  final int trustFriction;
  final int futurePull;
  final int imbalance;

  SignalScoreBand get attractionBand => signalScoreBandFor(attraction);
  SignalScoreBand get emotionalAlignmentBand =>
      signalScoreBandFor(emotionalAlignment);
  SignalScoreBand get tensionBand => signalScoreBandFor(tension);
  SignalScoreBand get trustFrictionBand => signalScoreBandFor(trustFriction);
  SignalScoreBand get futurePullBand => signalScoreBandFor(futurePull);
  SignalScoreBand get imbalanceBand => signalScoreBandFor(imbalance);

  SignalProfile copyWith({
    int? seed,
    String? generatorVersion,
    int? attraction,
    int? emotionalAlignment,
    int? tension,
    int? trustFriction,
    int? futurePull,
    int? imbalance,
  }) {
    return SignalProfile(
      seed: seed ?? this.seed,
      generatorVersion: generatorVersion ?? this.generatorVersion,
      attraction: attraction ?? this.attraction,
      emotionalAlignment: emotionalAlignment ?? this.emotionalAlignment,
      tension: tension ?? this.tension,
      trustFriction: trustFriction ?? this.trustFriction,
      futurePull: futurePull ?? this.futurePull,
      imbalance: imbalance ?? this.imbalance,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is SignalProfile &&
        other.seed == seed &&
        other.generatorVersion == generatorVersion &&
        other.attraction == attraction &&
        other.emotionalAlignment == emotionalAlignment &&
        other.tension == tension &&
        other.trustFriction == trustFriction &&
        other.futurePull == futurePull &&
        other.imbalance == imbalance;
  }

  @override
  int get hashCode => Object.hash(
    seed,
    generatorVersion,
    attraction,
    emotionalAlignment,
    tension,
    trustFriction,
    futurePull,
    imbalance,
  );
}
