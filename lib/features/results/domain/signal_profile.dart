import 'crush_profile_bands.dart';
import 'signal_score_band.dart';
import 'situationship_profile_bands.dart';
import 'talking_stage_profile_bands.dart';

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
    this.initiativeBand,
    this.interestBand,
    this.consistencyBand,
    this.talkingStageBlockadeBand,
    this.talkingStageDirectionBand,
    this.clarityBand,
    this.avoidanceBand,
    this.balanceBand,
    this.stayBand,
    this.situationshipDirectionBand,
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
      initiativeBand: _initiativeBandFromName(
        json['initiativeBand'] as String?,
      ),
      interestBand: _interestBandFromName(json['interestBand'] as String?),
      consistencyBand: _consistencyBandFromName(
        json['consistencyBand'] as String?,
      ),
      talkingStageBlockadeBand: _talkingStageBlockadeBandFromName(
        json['talkingStageBlockadeBand'] as String?,
      ),
      talkingStageDirectionBand: _talkingStageDirectionBandFromName(
        json['talkingStageDirectionBand'] as String?,
      ),
      clarityBand: _clarityBandFromName(json['clarityBand'] as String?),
      avoidanceBand: _avoidanceBandFromName(json['avoidanceBand'] as String?),
      balanceBand: _balanceBandFromName(json['balanceBand'] as String?),
      stayBand: _stayBandFromName(json['stayBand'] as String?),
      situationshipDirectionBand: _situationshipDirectionBandFromName(
        json['situationshipDirectionBand'] as String?,
      ),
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
  final InitiativeBand? initiativeBand;
  final InterestBand? interestBand;
  final ConsistencyBand? consistencyBand;
  final TalkingStageBlockadeBand? talkingStageBlockadeBand;
  final TalkingStageDirectionBand? talkingStageDirectionBand;
  final ClarityBand? clarityBand;
  final AvoidanceBand? avoidanceBand;
  final BalanceBand? balanceBand;
  final StayBand? stayBand;
  final SituationshipDirectionBand? situationshipDirectionBand;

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
    InitiativeBand? initiativeBand,
    bool clearInitiativeBand = false,
    InterestBand? interestBand,
    bool clearInterestBand = false,
    ConsistencyBand? consistencyBand,
    bool clearConsistencyBand = false,
    TalkingStageBlockadeBand? talkingStageBlockadeBand,
    bool clearTalkingStageBlockadeBand = false,
    TalkingStageDirectionBand? talkingStageDirectionBand,
    bool clearTalkingStageDirectionBand = false,
    ClarityBand? clarityBand,
    bool clearClarityBand = false,
    AvoidanceBand? avoidanceBand,
    bool clearAvoidanceBand = false,
    BalanceBand? balanceBand,
    bool clearBalanceBand = false,
    StayBand? stayBand,
    bool clearStayBand = false,
    SituationshipDirectionBand? situationshipDirectionBand,
    bool clearSituationshipDirectionBand = false,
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
      initiativeBand: clearInitiativeBand
          ? null
          : initiativeBand ?? this.initiativeBand,
      interestBand: clearInterestBand
          ? null
          : interestBand ?? this.interestBand,
      consistencyBand: clearConsistencyBand
          ? null
          : consistencyBand ?? this.consistencyBand,
      talkingStageBlockadeBand: clearTalkingStageBlockadeBand
          ? null
          : talkingStageBlockadeBand ?? this.talkingStageBlockadeBand,
      talkingStageDirectionBand: clearTalkingStageDirectionBand
          ? null
          : talkingStageDirectionBand ?? this.talkingStageDirectionBand,
      clarityBand: clearClarityBand ? null : clarityBand ?? this.clarityBand,
      avoidanceBand: clearAvoidanceBand
          ? null
          : avoidanceBand ?? this.avoidanceBand,
      balanceBand: clearBalanceBand ? null : balanceBand ?? this.balanceBand,
      stayBand: clearStayBand ? null : stayBand ?? this.stayBand,
      situationshipDirectionBand: clearSituationshipDirectionBand
          ? null
          : situationshipDirectionBand ?? this.situationshipDirectionBand,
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
        other.directionBand == directionBand &&
        other.initiativeBand == initiativeBand &&
        other.interestBand == interestBand &&
        other.consistencyBand == consistencyBand &&
        other.talkingStageBlockadeBand == talkingStageBlockadeBand &&
        other.talkingStageDirectionBand == talkingStageDirectionBand &&
        other.clarityBand == clarityBand &&
        other.avoidanceBand == avoidanceBand &&
        other.balanceBand == balanceBand &&
        other.stayBand == stayBand &&
        other.situationshipDirectionBand == situationshipDirectionBand;
  }

  @override
  int get hashCode => Object.hashAll([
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
    initiativeBand,
    interestBand,
    consistencyBand,
    talkingStageBlockadeBand,
    talkingStageDirectionBand,
    clarityBand,
    avoidanceBand,
    balanceBand,
    stayBand,
    situationshipDirectionBand,
  ]);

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
      'initiativeBand': initiativeBand?.name,
      'interestBand': interestBand?.name,
      'consistencyBand': consistencyBand?.name,
      'talkingStageBlockadeBand': talkingStageBlockadeBand?.name,
      'talkingStageDirectionBand': talkingStageDirectionBand?.name,
      'clarityBand': clarityBand?.name,
      'avoidanceBand': avoidanceBand?.name,
      'balanceBand': balanceBand?.name,
      'stayBand': stayBand?.name,
      'situationshipDirectionBand': situationshipDirectionBand?.name,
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

  static InitiativeBand? _initiativeBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in InitiativeBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static InterestBand? _interestBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in InterestBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static ConsistencyBand? _consistencyBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in ConsistencyBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static TalkingStageBlockadeBand? _talkingStageBlockadeBandFromName(
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in TalkingStageBlockadeBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static TalkingStageDirectionBand? _talkingStageDirectionBandFromName(
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in TalkingStageDirectionBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static ClarityBand? _clarityBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in ClarityBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static AvoidanceBand? _avoidanceBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in AvoidanceBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static BalanceBand? _balanceBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in BalanceBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static StayBand? _stayBandFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in StayBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static SituationshipDirectionBand? _situationshipDirectionBandFromName(
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in SituationshipDirectionBand.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }
}
