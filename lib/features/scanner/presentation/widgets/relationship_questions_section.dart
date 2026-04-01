import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/relationship_enums.dart';
import '../scan_option_localizations.dart';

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
      children: [
        DropdownButtonFormField<RelationshipChange>(
          initialValue: relationshipChange,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.relationshipChangeQuestion,
          ),
          items: [
            DropdownMenuItem<RelationshipChange>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...RelationshipChange.values.map(
              (value) => DropdownMenuItem<RelationshipChange>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onRelationshipChangeChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<ConflictStyle>(
          initialValue: conflictStyle,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.relationshipConflictStyleQuestion,
          ),
          items: [
            DropdownMenuItem<ConflictStyle>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...ConflictStyle.values.map(
              (value) => DropdownMenuItem<ConflictStyle>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onConflictStyleChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<EmotionalCloseness>(
          initialValue: emotionalCloseness,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.relationshipEmotionalClosenessQuestion,
          ),
          items: [
            DropdownMenuItem<EmotionalCloseness>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...EmotionalCloseness.values.map(
              (value) => DropdownMenuItem<EmotionalCloseness>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onEmotionalClosenessChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<RelationshipDoubt>(
          initialValue: relationshipDoubt,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.relationshipDoubtQuestion,
          ),
          items: [
            DropdownMenuItem<RelationshipDoubt>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...RelationshipDoubt.values.map(
              (value) => DropdownMenuItem<RelationshipDoubt>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onRelationshipDoubtChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<RelationshipDirection>(
          initialValue: relationshipDirection,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.relationshipDirectionQuestion,
          ),
          items: [
            DropdownMenuItem<RelationshipDirection>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...RelationshipDirection.values.map(
              (value) => DropdownMenuItem<RelationshipDirection>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onRelationshipDirectionChanged,
        ),
      ],
    );
  }
}
