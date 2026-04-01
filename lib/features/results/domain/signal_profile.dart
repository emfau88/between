import 'crush_profile_bands.dart';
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
    this.visibilityBand,
    this.signalBand,
    this.blockadeBand,
    this.directionBand,
  });

  factory SignalProfile.fromJson(Map<String, dynamic> json) {
    return SignalProfile(
      seed: json['seed'] as int,
      generatorVersion: json['generatorVersion'] as String,
      attraction: json['attraction'] as int,
      emotionalAlignment: json['emotionalAlignment'] as int,
      tension: json['tension'] as int,
      trustFriction: json['trustFriction'] as int,
      futurePull: json['futurePull'] as int,
      imbalance: json['imbalance'] as int,
      visibilityBand: _visibilityBandFromName(
        json['visibilityBand'] as String?,
      ),
      signalBand: _signalBandFromName(json['signalBand'] as String?),
      blockadeBand: _blockadeBandFromName(json['blockadeBand'] as String?),
      directionBand: _directionBandFromName(json['directionBand'] as String?),
    );
  }

  final int seed;
  final String generatorVersion;
  final int attraction;
  final int emotionalAlignment;
  final int tension;
  final int trustFriction;
  final int futurePull;
  final int imbalance;
  final VisibilityBand? visibilityBand;
  final SignalStrengthBand? signalBand;
  final BlockadeBand? blockadeBand;
  final DirectionBand? directionBand;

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
    VisibilityBand? visibilityBand,
    bool clearVisibilityBand = false,
    SignalStrengthBand? signalBand,
    bool clearSignalBand = false,
    BlockadeBand? blockadeBand,
    bool clearBlockadeBand = false,
    DirectionBand? directionBand,
    bool clearDirectionBand = false,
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
      visibilityBand: clearVisibilityBand
          ? null
          : visibilityBand ?? this.visibilityBand,
      signalBand: clearSignalBand ? null : signalBand ?? this.signalBand,
      blockadeBand: clearBlockadeBand
          ? null
          : blockadeBand ?? this.blockadeBand,
      directionBand: clearDirectionBand
          ? null
          : directionBand ?? this.directionBand,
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
        other.imbalance == imbalance &&
        other.visibilityBand == visibilityBand &&
        other.signalBand == signalBand &&
        other.blockadeBand == blockadeBand &&
        other.directionBand == directionBand;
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
    visibilityBand,
    signalBand,
    blockadeBand,
    directionBand,
  );

  Map<String, dynamic> toJson() {
    return {
      'seed': seed,
      'generatorVersion': generatorVersion,
      'attraction': attraction,
      'emotionalAlignment': emotionalAlignment,
      'tension': tension,
      'trustFriction': trustFriction,
      'futurePull': futurePull,
      'imbalance': imbalance,
      'visibilityBand': visibilityBand?.name,
      'signalBand': signalBand?.name,
      'blockadeBand': blockadeBand?.name,
      'directionBand': directionBand?.name,
    };
  }

  static VisibilityBand? _visibilityBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in VisibilityBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static SignalStrengthBand? _signalBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in SignalStrengthBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static BlockadeBand? _blockadeBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in BlockadeBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static DirectionBand? _directionBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in DirectionBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }
}
