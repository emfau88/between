import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/crush_signal_enums.dart';
import '../scan_option_localizations.dart';

class CrushQuestionsSection extends StatelessWidget {
  const CrushQuestionsSection({
    super.key,
    required this.contactFrequency,
    required this.personReaction,
    required this.signalClarity,
    required this.blockadeType,
    required this.situationDirection,
    required this.onContactFrequencyChanged,
    required this.onPersonReactionChanged,
    required this.onSignalClarityChanged,
    required this.onBlockadeTypeChanged,
    required this.onSituationDirectionChanged,
  });

  final ContactFrequency? contactFrequency;
  final PersonReaction? personReaction;
  final SignalClarity? signalClarity;
  final BlockadeType? blockadeType;
  final SituationDirection? situationDirection;
  final ValueChanged<ContactFrequency?> onContactFrequencyChanged;
  final ValueChanged<PersonReaction?> onPersonReactionChanged;
  final ValueChanged<SignalClarity?> onSignalClarityChanged;
  final ValueChanged<BlockadeType?> onBlockadeTypeChanged;
  final ValueChanged<SituationDirection?> onSituationDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        DropdownButtonFormField<ContactFrequency>(
          initialValue: contactFrequency,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.crushContactFrequencyQuestion,
          ),
          items: [
            DropdownMenuItem<ContactFrequency>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...ContactFrequency.values.map(
              (value) => DropdownMenuItem<ContactFrequency>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onContactFrequencyChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<PersonReaction>(
          initialValue: personReaction,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.crushPersonReactionQuestion,
          ),
          items: [
            DropdownMenuItem<PersonReaction>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...PersonReaction.values.map(
              (value) => DropdownMenuItem<PersonReaction>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onPersonReactionChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<SignalClarity>(
          initialValue: signalClarity,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.crushSignalClarityQuestion,
          ),
          items: [
            DropdownMenuItem<SignalClarity>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...SignalClarity.values.map(
              (value) => DropdownMenuItem<SignalClarity>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onSignalClarityChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<BlockadeType>(
          initialValue: blockadeType,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.crushBlockadeTypeQuestion,
          ),
          items: [
            DropdownMenuItem<BlockadeType>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...BlockadeType.values.map(
              (value) => DropdownMenuItem<BlockadeType>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onBlockadeTypeChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<SituationDirection>(
          initialValue: situationDirection,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.crushSituationDirectionQuestion,
          ),
          items: [
            DropdownMenuItem<SituationDirection>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...SituationDirection.values.map(
              (value) => DropdownMenuItem<SituationDirection>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onSituationDirectionChanged,
        ),
      ],
    );
  }
}
