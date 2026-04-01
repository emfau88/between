import 'crush_signal_enums.dart';
import 'current_concern.dart';
import 'relationship_type.dart';
import 'situationship_enums.dart';
import 'talking_stage_enums.dart';

class ScanInput {
  const ScanInput({
    this.personAName = '',
    this.personBName = '',
    this.personABirthday,
    this.personBBirthday,
    this.relationshipType,
    this.currentConcern,
    this.contactFrequency,
    this.personReaction,
    this.signalClarity,
    this.blockadeType,
    this.situationDirection,
    this.contactInitiative,
    this.interestQuality,
    this.contactConsistency,
    this.talkingStageBlockade,
    this.talkingStageDirection,
    this.situationshipClarity,
    this.commitmentAvoidance,
    this.emotionalBalance,
    this.stayReason,
    this.situationshipDirection,
  });

  factory ScanInput.fromJson(Map<String, dynamic> json) {
    return ScanInput(
      personAName: json['personAName'] as String? ?? '',
      personBName: json['personBName'] as String? ?? '',
      personABirthday: _dateFromString(json['personABirthday'] as String?),
      personBBirthday: _dateFromString(json['personBBirthday'] as String?),
      relationshipType: _relationshipTypeFromName(
        json['relationshipType'] as String?,
      ),
      currentConcern: _currentConcernFromName(
        json['currentConcern'] as String?,
      ),
      contactFrequency: _contactFrequencyFromName(
        json['contactFrequency'] as String?,
      ),
      personReaction: _personReactionFromName(
        json['personReaction'] as String?,
      ),
      signalClarity: _signalClarityFromName(json['signalClarity'] as String?),
      blockadeType: _blockadeTypeFromName(json['blockadeType'] as String?),
      situationDirection: _situationDirectionFromName(
        json['situationDirection'] as String?,
      ),
      contactInitiative: _contactInitiativeFromName(
        json['contactInitiative'] as String?,
      ),
      interestQuality: _interestQualityFromName(
        json['interestQuality'] as String?,
      ),
      contactConsistency: _contactConsistencyFromName(
        json['contactConsistency'] as String?,
      ),
      talkingStageBlockade: _talkingStageBlockadeFromName(
        json['talkingStageBlockade'] as String?,
      ),
      talkingStageDirection: _talkingStageDirectionFromName(
        json['talkingStageDirection'] as String?,
      ),
      situationshipClarity: _situationshipClarityFromName(
        json['situationshipClarity'] as String?,
      ),
      commitmentAvoidance: _commitmentAvoidanceFromName(
        json['commitmentAvoidance'] as String?,
      ),
      emotionalBalance: _emotionalBalanceFromName(
        json['emotionalBalance'] as String?,
      ),
      stayReason: _stayReasonFromName(json['stayReason'] as String?),
      situationshipDirection: _situationshipDirectionFromName(
        json['situationshipDirection'] as String?,
      ),
    );
  }

  final String personAName;
  final String personBName;
  final DateTime? personABirthday;
  final DateTime? personBBirthday;
  final RelationshipType? relationshipType;
  final CurrentConcern? currentConcern;
  final ContactFrequency? contactFrequency;
  final PersonReaction? personReaction;
  final SignalClarity? signalClarity;
  final BlockadeType? blockadeType;
  final SituationDirection? situationDirection;
  final ContactInitiative? contactInitiative;
  final InterestQuality? interestQuality;
  final ContactConsistency? contactConsistency;
  final TalkingStageBlockade? talkingStageBlockade;
  final TalkingStageDirection? talkingStageDirection;
  final SituationshipClarity? situationshipClarity;
  final CommitmentAvoidance? commitmentAvoidance;
  final EmotionalBalance? emotionalBalance;
  final StayReason? stayReason;
  final SituationshipDirection? situationshipDirection;

  ScanInput copyWith({
    String? personAName,
    String? personBName,
    DateTime? personABirthday,
    bool clearPersonABirthday = false,
    DateTime? personBBirthday,
    bool clearPersonBBirthday = false,
    RelationshipType? relationshipType,
    bool clearRelationshipType = false,
    CurrentConcern? currentConcern,
    bool clearCurrentConcern = false,
    ContactFrequency? contactFrequency,
    bool clearContactFrequency = false,
    PersonReaction? personReaction,
    bool clearPersonReaction = false,
    SignalClarity? signalClarity,
    bool clearSignalClarity = false,
    BlockadeType? blockadeType,
    bool clearBlockadeType = false,
    SituationDirection? situationDirection,
    bool clearSituationDirection = false,
    ContactInitiative? contactInitiative,
    bool clearContactInitiative = false,
    InterestQuality? interestQuality,
    bool clearInterestQuality = false,
    ContactConsistency? contactConsistency,
    bool clearContactConsistency = false,
    TalkingStageBlockade? talkingStageBlockade,
    bool clearTalkingStageBlockade = false,
    TalkingStageDirection? talkingStageDirection,
    bool clearTalkingStageDirection = false,
    SituationshipClarity? situationshipClarity,
    bool clearSituationshipClarity = false,
    CommitmentAvoidance? commitmentAvoidance,
    bool clearCommitmentAvoidance = false,
    EmotionalBalance? emotionalBalance,
    bool clearEmotionalBalance = false,
    StayReason? stayReason,
    bool clearStayReason = false,
    SituationshipDirection? situationshipDirection,
    bool clearSituationshipDirection = false,
  }) {
    return ScanInput(
      personAName: personAName ?? this.personAName,
      personBName: personBName ?? this.personBName,
      personABirthday: clearPersonABirthday
          ? null
          : personABirthday ?? this.personABirthday,
      personBBirthday: clearPersonBBirthday
          ? null
          : personBBirthday ?? this.personBBirthday,
      relationshipType: clearRelationshipType
          ? null
          : relationshipType ?? this.relationshipType,
      currentConcern: clearCurrentConcern
          ? null
          : currentConcern ?? this.currentConcern,
      contactFrequency: clearContactFrequency
          ? null
          : contactFrequency ?? this.contactFrequency,
      personReaction: clearPersonReaction
          ? null
          : personReaction ?? this.personReaction,
      signalClarity: clearSignalClarity
          ? null
          : signalClarity ?? this.signalClarity,
      blockadeType: clearBlockadeType
          ? null
          : blockadeType ?? this.blockadeType,
      situationDirection: clearSituationDirection
          ? null
          : situationDirection ?? this.situationDirection,
      contactInitiative: clearContactInitiative
          ? null
          : contactInitiative ?? this.contactInitiative,
      interestQuality: clearInterestQuality
          ? null
          : interestQuality ?? this.interestQuality,
      contactConsistency: clearContactConsistency
          ? null
          : contactConsistency ?? this.contactConsistency,
      talkingStageBlockade: clearTalkingStageBlockade
          ? null
          : talkingStageBlockade ?? this.talkingStageBlockade,
      talkingStageDirection: clearTalkingStageDirection
          ? null
          : talkingStageDirection ?? this.talkingStageDirection,
      situationshipClarity: clearSituationshipClarity
          ? null
          : situationshipClarity ?? this.situationshipClarity,
      commitmentAvoidance: clearCommitmentAvoidance
          ? null
          : commitmentAvoidance ?? this.commitmentAvoidance,
      emotionalBalance: clearEmotionalBalance
          ? null
          : emotionalBalance ?? this.emotionalBalance,
      stayReason: clearStayReason ? null : stayReason ?? this.stayReason,
      situationshipDirection: clearSituationshipDirection
          ? null
          : situationshipDirection ?? this.situationshipDirection,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personAName': personAName,
      'personBName': personBName,
      'personABirthday': personABirthday?.toIso8601String(),
      'personBBirthday': personBBirthday?.toIso8601String(),
      'relationshipType': relationshipType?.name,
      'currentConcern': currentConcern?.name,
      'contactFrequency': contactFrequency?.name,
      'personReaction': personReaction?.name,
      'signalClarity': signalClarity?.name,
      'blockadeType': blockadeType?.name,
      'situationDirection': situationDirection?.name,
      'contactInitiative': contactInitiative?.name,
      'interestQuality': interestQuality?.name,
      'contactConsistency': contactConsistency?.name,
      'talkingStageBlockade': talkingStageBlockade?.name,
      'talkingStageDirection': talkingStageDirection?.name,
      'situationshipClarity': situationshipClarity?.name,
      'commitmentAvoidance': commitmentAvoidance?.name,
      'emotionalBalance': emotionalBalance?.name,
      'stayReason': stayReason?.name,
      'situationshipDirection': situationshipDirection?.name,
    };
  }

  static DateTime? _dateFromString(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    return DateTime.tryParse(value);
  }

  static RelationshipType? _relationshipTypeFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final type in RelationshipType.values) {
      if (type.name == value) {
        return type;
      }
    }

    return null;
  }

  static CurrentConcern? _currentConcernFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final concern in CurrentConcern.values) {
      if (concern.name == value) {
        return concern;
      }
    }

    return null;
  }

  static ContactFrequency? _contactFrequencyFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in ContactFrequency.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static PersonReaction? _personReactionFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in PersonReaction.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static SignalClarity? _signalClarityFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in SignalClarity.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static BlockadeType? _blockadeTypeFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in BlockadeType.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static SituationDirection? _situationDirectionFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in SituationDirection.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static ContactInitiative? _contactInitiativeFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in ContactInitiative.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static InterestQuality? _interestQualityFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in InterestQuality.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static ContactConsistency? _contactConsistencyFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in ContactConsistency.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static TalkingStageBlockade? _talkingStageBlockadeFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in TalkingStageBlockade.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static TalkingStageDirection? _talkingStageDirectionFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in TalkingStageDirection.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static SituationshipClarity? _situationshipClarityFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in SituationshipClarity.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static CommitmentAvoidance? _commitmentAvoidanceFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in CommitmentAvoidance.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static EmotionalBalance? _emotionalBalanceFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in EmotionalBalance.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static StayReason? _stayReasonFromName(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in StayReason.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }

  static SituationshipDirection? _situationshipDirectionFromName(
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      return null;
    }

    for (final item in SituationshipDirection.values) {
      if (item.name == value) {
        return item;
      }
    }

    return null;
  }
}
