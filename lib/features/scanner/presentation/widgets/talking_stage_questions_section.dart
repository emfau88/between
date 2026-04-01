import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/talking_stage_enums.dart';
import '../scan_option_localizations.dart';
import 'scan_chip_question.dart';

class TalkingStageQuestionsSection extends StatelessWidget {
  const TalkingStageQuestionsSection({
    super.key,
    required this.contactInitiative,
    required this.interestQuality,
    required this.contactConsistency,
    required this.talkingStageBlockade,
    required this.talkingStageDirection,
    required this.onContactInitiativeChanged,
    required this.onInterestQualityChanged,
    required this.onContactConsistencyChanged,
    required this.onTalkingStageBlockadeChanged,
    required this.onTalkingStageDirectionChanged,
  });

  final ContactInitiative? contactInitiative;
  final InterestQuality? interestQuality;
  final ContactConsistency? contactConsistency;
  final TalkingStageBlockade? talkingStageBlockade;
  final TalkingStageDirection? talkingStageDirection;
  final ValueChanged<ContactInitiative?> onContactInitiativeChanged;
  final ValueChanged<InterestQuality?> onInterestQualityChanged;
  final ValueChanged<ContactConsistency?> onContactConsistencyChanged;
  final ValueChanged<TalkingStageBlockade?> onTalkingStageBlockadeChanged;
  final ValueChanged<TalkingStageDirection?> onTalkingStageDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScanChipQuestion<ContactInitiative>(
          label: l10n.talkingStageContactInitiativeQuestion,
          options: ContactInitiative.values,
          selectedValue: contactInitiative,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onContactInitiativeChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<InterestQuality>(
          label: l10n.talkingStageInterestQualityQuestion,
          options: InterestQuality.values,
          selectedValue: interestQuality,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onInterestQualityChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<ContactConsistency>(
          label: l10n.talkingStageContactConsistencyQuestion,
          options: ContactConsistency.values,
          selectedValue: contactConsistency,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onContactConsistencyChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<TalkingStageBlockade>(
          label: l10n.talkingStageBlockadeQuestion,
          options: TalkingStageBlockade.values,
          selectedValue: talkingStageBlockade,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onTalkingStageBlockadeChanged,
        ),
        const SizedBox(height: 20),
        ScanChipQuestion<TalkingStageDirection>(
          label: l10n.talkingStageDirectionQuestion,
          options: TalkingStageDirection.values,
          selectedValue: talkingStageDirection,
          labelBuilder: (value) => value.localizedLabel(l10n),
          onChanged: onTalkingStageDirectionChanged,
        ),
      ],
    );
  }
}
