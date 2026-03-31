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
  });

  final String personAName;
  final String personBName;
  final DateTime? personABirthday;
  final DateTime? personBBirthday;
  final RelationshipType? relationshipType;
  final CurrentConcern? currentConcern;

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
    );
  }
}
