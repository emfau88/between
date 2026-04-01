import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/relationship_enums.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

class RelationshipQuestionsSection extends StatelessWidget {
  const RelationshipQuestionsSection({
    super.key,
    required this.relationshipChange,
    required this.conflictStyle,
    required this.emotionalCloseness,
    required this.relationshipDoubt,
    required this.relationshipDirection,
    required this.onRelationshipChangeChanged,
    required this.onConflictStyleChanged,
    required this.onEmotionalClosenessChanged,
    required this.onRelationshipDoubtChanged,
    required this.onRelationshipDirectionChanged,
  });

  final RelationshipChange? relationshipChange;
  final ConflictStyle? conflictStyle;
  final EmotionalCloseness? emotionalCloseness;
  final RelationshipDoubt? relationshipDoubt;
  final RelationshipDirection? relationshipDirection;
  final ValueChanged<RelationshipChange?> onRelationshipChangeChanged;
  final ValueChanged<ConflictStyle?> onConflictStyleChanged;
  final ValueChanged<EmotionalCloseness?> onEmotionalClosenessChanged;
  final ValueChanged<RelationshipDoubt?> onRelationshipDoubtChanged;
  final ValueChanged<RelationshipDirection?> onRelationshipDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScanChipQuestion<RelationshipChange>(
          label: l10n.relationshipChangeQuestion,
          options: RelationshipChange.values,
          selectedValue: relationshipChange,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onRelationshipChangeChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<ConflictStyle>(
          label: l10n.relationshipConflictStyleQuestion,
          options: ConflictStyle.values,
          selectedValue: conflictStyle,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onConflictStyleChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<EmotionalCloseness>(
          label: l10n.relationshipEmotionalClosenessQuestion,
          options: EmotionalCloseness.values,
          selectedValue: emotionalCloseness,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onEmotionalClosenessChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<RelationshipDoubt>(
          label: l10n.relationshipDoubtQuestion,
          options: RelationshipDoubt.values,
          selectedValue: relationshipDoubt,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onRelationshipDoubtChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<RelationshipDirection>(
          label: l10n.relationshipDirectionQuestion,
          options: RelationshipDirection.values,
          selectedValue: relationshipDirection,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onRelationshipDirectionChanged,
        ),
      ],
    );
  }
}
