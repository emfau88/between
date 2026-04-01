import 'package:flutter/material.dart';

import '../../../../app/l10n/app_localizations.dart';
import '../../domain/talking_stage_enums.dart';
import '../scan_option_localizations.dart';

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
      children: [
        DropdownButtonFormField<ContactInitiative>(
          initialValue: contactInitiative,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.talkingStageContactInitiativeQuestion,
          ),
          items: [
            DropdownMenuItem<ContactInitiative>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...ContactInitiative.values.map(
              (value) => DropdownMenuItem<ContactInitiative>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onContactInitiativeChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<InterestQuality>(
          initialValue: interestQuality,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.talkingStageInterestQualityQuestion,
          ),
          items: [
            DropdownMenuItem<InterestQuality>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...InterestQuality.values.map(
              (value) => DropdownMenuItem<InterestQuality>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onInterestQualityChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<ContactConsistency>(
          initialValue: contactConsistency,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.talkingStageContactConsistencyQuestion,
          ),
          items: [
            DropdownMenuItem<ContactConsistency>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...ContactConsistency.values.map(
              (value) => DropdownMenuItem<ContactConsistency>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onContactConsistencyChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<TalkingStageBlockade>(
          initialValue: talkingStageBlockade,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.talkingStageBlockadeQuestion,
          ),
          items: [
            DropdownMenuItem<TalkingStageBlockade>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...TalkingStageBlockade.values.map(
              (value) => DropdownMenuItem<TalkingStageBlockade>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onTalkingStageBlockadeChanged,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<TalkingStageDirection>(
          initialValue: talkingStageDirection,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.talkingStageDirectionQuestion,
          ),
          items: [
            DropdownMenuItem<TalkingStageDirection>(
              value: null,
              child: Text(l10n.scanOptionalSelectionLabel),
            ),
            ...TalkingStageDirection.values.map(
              (value) => DropdownMenuItem<TalkingStageDirection>(
                value: value,
                child: Text(value.localizedLabel(l10n)),
              ),
            ),
          ],
          onChanged: onTalkingStageDirectionChanged,
        ),
      ],
    );
  }
}
