import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/crush_signal_enums.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScanChipQuestion<ContactFrequency>(
          label: l10n.crushContactFrequencyQuestion,
          options: ContactFrequency.values,
          selectedValue: contactFrequency,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onContactFrequencyChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<PersonReaction>(
          label: l10n.crushPersonReactionQuestion,
          options: PersonReaction.values,
          selectedValue: personReaction,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onPersonReactionChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<SignalClarity>(
          label: l10n.crushSignalClarityQuestion,
          options: SignalClarity.values,
          selectedValue: signalClarity,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onSignalClarityChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<BlockadeType>(
          label: l10n.crushBlockadeTypeQuestion,
          options: BlockadeType.values,
          selectedValue: blockadeType,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onBlockadeTypeChanged,
        ),
        const SizedBox(height: 24),
        ScanChipQuestion<SituationDirection>(
          label: l10n.crushSituationDirectionQuestion,
          options: SituationDirection.values,
          selectedValue: situationDirection,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onSituationDirectionChanged,
        ),
      ],
    );
  }
}
