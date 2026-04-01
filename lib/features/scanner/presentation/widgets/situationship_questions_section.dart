import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/situationship_enums.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScanChipQuestion<SituationshipClarity>(
          label: l10n.situationshipClarityQuestion,
          options: SituationshipClarity.values,
          selectedValue: situationshipClarity,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onSituationshipClarityChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<CommitmentAvoidance>(
          label: l10n.situationshipCommitmentAvoidanceQuestion,
          options: CommitmentAvoidance.values,
          selectedValue: commitmentAvoidance,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onCommitmentAvoidanceChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<EmotionalBalance>(
          label: l10n.situationshipEmotionalBalanceQuestion,
          options: EmotionalBalance.values,
          selectedValue: emotionalBalance,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onEmotionalBalanceChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<StayReason>(
          label: l10n.situationshipStayReasonQuestion,
          options: StayReason.values,
          selectedValue: stayReason,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onStayReasonChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<SituationshipDirection>(
          label: l10n.situationshipDirectionQuestion,
          options: SituationshipDirection.values,
          selectedValue: situationshipDirection,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onSituationshipDirectionChanged,
        ),
      ],
    );
  }
}
