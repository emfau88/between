import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/situationship_enums.dart';
import '../scan_option_localizations.dart';

class SituationshipQuestionsSection extends StatelessWidget {
  const SituationshipQuestionsSection({
    super.key,
    required this.situationshipClarity,
    required this.commitmentAvoidance,
    required this.emotionalBalance,
    required this.stayReason,
    required this.situationshipDirection,
    required this.onSituationshipClarityChanged,
    required this.onCommitmentAvoidanceChanged,
    required this.onEmotionalBalanceChanged,
    required this.onStayReasonChanged,
    required this.onSituationshipDirectionChanged,
  });

  final SituationshipClarity? situationshipClarity;
  final CommitmentAvoidance? commitmentAvoidance;
  final EmotionalBalance? emotionalBalance;
  final StayReason? stayReason;
  final SituationshipDirection? situationshipDirection;
  final ValueChanged<SituationshipClarity?> onSituationshipClarityChanged;
  final ValueChanged<CommitmentAvoidance?> onCommitmentAvoidanceChanged;
  final ValueChanged<EmotionalBalance?> onEmotionalBalanceChanged;
  final ValueChanged<StayReason?> onStayReasonChanged;
  final ValueChanged<SituationshipDirection?> onSituationshipDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        DropdownButtonFormField<SituationshipClarity>(
          initialValue: situationshipClarity,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.situationshipClarityQuestion,
          ),
          items: [
            DropdownMenuItem<SituationshipClarity>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...SituationshipClarity.values.map(
              (value) => DropdownMenuItem<SituationshipClarity>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onSituationshipClarityChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<CommitmentAvoidance>(
          initialValue: commitmentAvoidance,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.situationshipCommitmentAvoidanceQuestion,
          ),
          items: [
            DropdownMenuItem<CommitmentAvoidance>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...CommitmentAvoidance.values.map(
              (value) => DropdownMenuItem<CommitmentAvoidance>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onCommitmentAvoidanceChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<EmotionalBalance>(
          initialValue: emotionalBalance,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.situationshipEmotionalBalanceQuestion,
          ),
          items: [
            DropdownMenuItem<EmotionalBalance>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...EmotionalBalance.values.map(
              (value) => DropdownMenuItem<EmotionalBalance>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onEmotionalBalanceChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<StayReason>(
          initialValue: stayReason,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.situationshipStayReasonQuestion,
          ),
          items: [
            DropdownMenuItem<StayReason>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...StayReason.values.map(
              (value) => DropdownMenuItem<StayReason>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onStayReasonChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<SituationshipDirection>(
          initialValue: situationshipDirection,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.situationshipDirectionQuestion,
          ),
          items: [
            DropdownMenuItem<SituationshipDirection>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...SituationshipDirection.values.map(
              (value) => DropdownMenuItem<SituationshipDirection>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onSituationshipDirectionChanged,
        ),
      ],
    );
  }
}
