import 'crush_signal_enums.dart';
import 'current_concern.dart';
import 'relationship_type.dart';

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
}
