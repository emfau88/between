import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router/app_router.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../settings/domain/settings_repository_provider.dart';
import '../domain/relationship_type.dart';
import '../domain/scan_input_validator.dart';
import 'scanner_form_provider.dart';
import 'scanner_form_state.dart';
import 'widgets/breakup_questions_section.dart';
import 'widgets/crush_questions_section.dart';
import 'widgets/current_concern_selector.dart';
import 'widgets/relationship_questions_section.dart';
import 'widgets/relationship_type_selector.dart';
import 'widgets/scanner_date_field.dart';
import 'widgets/scanner_name_fields_section.dart';
import 'widgets/situationship_questions_section.dart';
import 'widgets/talking_stage_questions_section.dart';

class ScanInputScreen extends ConsumerStatefulWidget {
  const ScanInputScreen({super.key});

  @override
  ConsumerState<ScanInputScreen> createState() => _ScanInputScreenState();
}

class _ScanInputScreenState extends ConsumerState<ScanInputScreen> {
  late final TextEditingController _personAController;
  late final TextEditingController _personBController;
  bool _namePreloaded = false;

  @override
  void initState() {
    super.initState();
    _personAController = TextEditingController();
    _personBController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_namePreloaded) {
      _namePreloaded = true;
      final saved = ref.read(settingsRepositoryProvider).loadUserName();
      if (saved != null && saved.isNotEmpty && _personAController.text.isEmpty) {
        _personAController.text = saved;
        ref.read(scannerFormProvider.notifier).updatePersonAName(saved);
      }
    }
  }

  @override
  void dispose() {
    _personAController.dispose();
    _personBController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formState = ref.watch(scannerFormProvider);
    final controller = ref.read(scannerFormProvider.notifier);
    final input = formState.input;

    _syncControllers(input.personAName, input.personBName);

    return AppScaffold(
      title: l10n.scanScreenTitle,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.goNamed(AppRoute.home.name);
          }
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.scanScreenIntro,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 28),
            ScannerNameFieldsSection(
              personAController: _personAController,
              personBController: _personBController,
              personAErrorText: _errorTextFor(
                l10n,
                formState,
                ScanInputField.personAName,
              ),
              personBErrorText: _errorTextFor(
                l10n,
                formState,
                ScanInputField.personBName,
              ),
              personALabel: l10n.scanYourNameLabel,
              personBLabel: l10n.scanOtherPersonLabel,
              onPersonAChanged: controller.updatePersonAName,
              onPersonBChanged: controller.updatePersonBName,
            ),
            const SizedBox(height: 28),
            RelationshipTypeSelector(
              value: input.relationshipType,
              onChanged: controller.updateRelationshipType,
            ),
            const SizedBox(height: 20),
            CurrentConcernSelector(
              value: input.currentConcern,
              onChanged: controller.updateCurrentConcern,
            ),
            if (input.relationshipType == RelationshipType.crush) ...[
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  l10n.scanSettingQuestionsLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B5A8A),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              CrushQuestionsSection(
                contactFrequency: input.contactFrequency,
                personReaction: input.personReaction,
                signalClarity: input.signalClarity,
                blockadeType: input.blockadeType,
                situationDirection: input.situationDirection,
                onContactFrequencyChanged: controller.updateContactFrequency,
                onPersonReactionChanged: controller.updatePersonReaction,
                onSignalClarityChanged: controller.updateSignalClarity,
                onBlockadeTypeChanged: controller.updateBlockadeType,
                onSituationDirectionChanged:
                    controller.updateSituationDirection,
              ),
            ],
            if (input.relationshipType == RelationshipType.talkingStage) ...[
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  l10n.scanSettingQuestionsLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B5A8A),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              TalkingStageQuestionsSection(
                contactInitiative: input.contactInitiative,
                interestQuality: input.interestQuality,
                contactConsistency: input.contactConsistency,
                talkingStageBlockade: input.talkingStageBlockade,
                talkingStageDirection: input.talkingStageDirection,
                onContactInitiativeChanged: controller.updateContactInitiative,
                onInterestQualityChanged: controller.updateInterestQuality,
                onContactConsistencyChanged:
                    controller.updateContactConsistency,
                onTalkingStageBlockadeChanged:
                    controller.updateTalkingStageBlockade,
                onTalkingStageDirectionChanged:
                    controller.updateTalkingStageDirection,
              ),
            ],
            if (input.relationshipType == RelationshipType.situationship) ...[
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  l10n.scanSettingQuestionsLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B5A8A),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              SituationshipQuestionsSection(
                situationshipClarity: input.situationshipClarity,
                commitmentAvoidance: input.commitmentAvoidance,
                emotionalBalance: input.emotionalBalance,
                stayReason: input.stayReason,
                situationshipDirection: input.situationshipDirection,
                onSituationshipClarityChanged:
                    controller.updateSituationshipClarity,
                onCommitmentAvoidanceChanged:
                    controller.updateCommitmentAvoidance,
                onEmotionalBalanceChanged: controller.updateEmotionalBalance,
                onStayReasonChanged: controller.updateStayReason,
                onSituationshipDirectionChanged:
                    controller.updateSituationshipDirection,
              ),
            ],
            if (input.relationshipType == RelationshipType.breakupEx) ...[
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  l10n.scanSettingQuestionsLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B5A8A),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              BreakupQuestionsSection(
                breakupInitiative: input.breakupInitiative,
                breakupContact: input.breakupContact,
                breakupUnresolved: input.breakupUnresolved,
                breakupEmotionalStand: input.breakupEmotionalStand,
                breakupDirection: input.breakupDirection,
                onBreakupInitiativeChanged: controller.updateBreakupInitiative,
                onBreakupContactChanged: controller.updateBreakupContact,
                onBreakupUnresolvedChanged: controller.updateBreakupUnresolved,
                onBreakupEmotionalStandChanged:
                    controller.updateBreakupEmotionalStand,
                onBreakupDirectionChanged: controller.updateBreakupDirection,
              ),
            ],
            if (input.relationshipType == RelationshipType.relationship) ...[
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  l10n.scanSettingQuestionsLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B5A8A),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              RelationshipQuestionsSection(
                relationshipChange: input.relationshipChange,
                conflictStyle: input.conflictStyle,
                emotionalCloseness: input.emotionalCloseness,
                relationshipDoubt: input.relationshipDoubt,
                relationshipDirection: input.relationshipDirection,
                onRelationshipChangeChanged:
                    controller.updateRelationshipChange,
                onConflictStyleChanged: controller.updateConflictStyle,
                onEmotionalClosenessChanged:
                    controller.updateEmotionalCloseness,
                onRelationshipDoubtChanged: controller.updateRelationshipDoubt,
                onRelationshipDirectionChanged:
                    controller.updateRelationshipDirection,
              ),
            ],
            const SizedBox(height: 28),
            Text(
              l10n.scanBirthdayMicrocopy,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: const Color(0xFF6B5A8A),
              ),
            ),
            const SizedBox(height: 10),
            ScannerDateField(
              label: l10n.scanYourBirthdayLabel,
              localeName: Localizations.localeOf(context).toLanguageTag(),
              clearLabel: l10n.scanClearDateLabel,
              value: input.personABirthday,
              onSelectDate: () => _selectDate(
                initialDate: input.personABirthday,
                onSelected: controller.updatePersonABirthday,
              ),
              onClear: () => controller.updatePersonABirthday(null),
            ),
            const SizedBox(height: 18),
            ScannerDateField(
              label: l10n.scanOtherBirthdayLabel,
              localeName: Localizations.localeOf(context).toLanguageTag(),
              clearLabel: l10n.scanClearDateLabel,
              value: input.personBBirthday,
              onSelectDate: () => _selectDate(
                initialDate: input.personBBirthday,
                onSelected: controller.updatePersonBBirthday,
              ),
              onClear: () => controller.updatePersonBBirthday(null),
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: l10n.scanSubmitLabel,
              onPressed: () {
                final success = controller.submit(
                  Localizations.localeOf(context),
                );

                if (success) {
                  context.goNamed(AppRoute.results.name);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  String? _errorTextFor(
    AppLocalizations l10n,
    ScannerFormState state,
    ScanInputField field,
  ) {
    if (!state.showErrors) {
      return null;
    }

    final error = state.validationResult.errorFor(field);
    if (error == null) {
      return null;
    }

    switch (error) {
      case ScanValidationError.required:
        return l10n.scanRequiredNameError;
    }
  }

  Future<void> _selectDate({
    required DateTime? initialDate,
    required ValueChanged<DateTime?> onSelected,
  }) async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime(now.year - 25),
      firstDate: DateTime(1900),
      lastDate: now,
    );

    if (pickedDate != null) {
      onSelected(pickedDate);
    }
  }

  void _syncControllers(String personAName, String personBName) {
    if (_personAController.text != personAName) {
      _personAController.value = _personAController.value.copyWith(
        text: personAName,
        selection: TextSelection.collapsed(offset: personAName.length),
      );
    }

    if (_personBController.text != personBName) {
      _personBController.value = _personBController.value.copyWith(
        text: personBName,
        selection: TextSelection.collapsed(offset: personBName.length),
      );
    }
  }
}
