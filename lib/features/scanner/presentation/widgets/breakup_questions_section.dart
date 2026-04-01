import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/breakup_enums.dart';
import '../scan_option_localizations.dart';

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
      children: [
        DropdownButtonFormField<BreakupInitiative>(
          initialValue: breakupInitiative,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.breakupInitiativeQuestion,
          ),
          items: [
            DropdownMenuItem<BreakupInitiative>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...BreakupInitiative.values.map(
              (value) => DropdownMenuItem<BreakupInitiative>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onBreakupInitiativeChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<BreakupContact>(
          initialValue: breakupContact,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.breakupContactQuestion),
          items: [
            DropdownMenuItem<BreakupContact>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...BreakupContact.values.map(
              (value) => DropdownMenuItem<BreakupContact>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onBreakupContactChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<BreakupUnresolved>(
          initialValue: breakupUnresolved,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.breakupUnresolvedQuestion,
          ),
          items: [
            DropdownMenuItem<BreakupUnresolved>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...BreakupUnresolved.values.map(
              (value) => DropdownMenuItem<BreakupUnresolved>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onBreakupUnresolvedChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<BreakupEmotionalStand>(
          initialValue: breakupEmotionalStand,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.breakupEmotionalStandQuestion,
          ),
          items: [
            DropdownMenuItem<BreakupEmotionalStand>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...BreakupEmotionalStand.values.map(
              (value) => DropdownMenuItem<BreakupEmotionalStand>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onBreakupEmotionalStandChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<BreakupDirection>(
          initialValue: breakupDirection,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.breakupDirectionQuestion),
          items: [
            DropdownMenuItem<BreakupDirection>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...BreakupDirection.values.map(
              (value) => DropdownMenuItem<BreakupDirection>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onBreakupDirectionChanged,
        ),
      ],
    );
  }
}
