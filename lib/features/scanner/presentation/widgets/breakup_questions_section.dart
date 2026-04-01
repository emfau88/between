import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/breakup_enums.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

class BreakupQuestionsSection extends StatelessWidget {
  const BreakupQuestionsSection({
    super.key,
    required this.breakupInitiative,
    required this.breakupContact,
    required this.breakupUnresolved,
    required this.breakupEmotionalStand,
    required this.breakupDirection,
    required this.onBreakupInitiativeChanged,
    required this.onBreakupContactChanged,
    required this.onBreakupUnresolvedChanged,
    required this.onBreakupEmotionalStandChanged,
    required this.onBreakupDirectionChanged,
  });

  final BreakupInitiative? breakupInitiative;
  final BreakupContact? breakupContact;
  final BreakupUnresolved? breakupUnresolved;
  final BreakupEmotionalStand? breakupEmotionalStand;
  final BreakupDirection? breakupDirection;
  final ValueChanged<BreakupInitiative?> onBreakupInitiativeChanged;
  final ValueChanged<BreakupContact?> onBreakupContactChanged;
  final ValueChanged<BreakupUnresolved?> onBreakupUnresolvedChanged;
  final ValueChanged<BreakupEmotionalStand?> onBreakupEmotionalStandChanged;
  final ValueChanged<BreakupDirection?> onBreakupDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScanChipQuestion<BreakupInitiative>(
          label: l10n.breakupInitiativeQuestion,
          options: BreakupInitiative.values,
          selectedValue: breakupInitiative,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onBreakupInitiativeChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<BreakupContact>(
          label: l10n.breakupContactQuestion,
          options: BreakupContact.values,
          selectedValue: breakupContact,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onBreakupContactChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<BreakupUnresolved>(
          label: l10n.breakupUnresolvedQuestion,
          options: BreakupUnresolved.values,
          selectedValue: breakupUnresolved,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onBreakupUnresolvedChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<BreakupEmotionalStand>(
          label: l10n.breakupEmotionalStandQuestion,
          options: BreakupEmotionalStand.values,
          selectedValue: breakupEmotionalStand,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onBreakupEmotionalStandChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<BreakupDirection>(
          label: l10n.breakupDirectionQuestion,
          options: BreakupDirection.values,
          selectedValue: breakupDirection,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onBreakupDirectionChanged,
        ),
      ],
    );
  }
}
