import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../results/domain/insight_generation_providers.dart';
import '../../results/presentation/current_scan_draft_provider.dart';
import '../domain/crush_signal_enums.dart';
import '../domain/current_concern.dart';
import '../domain/relationship_type.dart';
import '../domain/scan_input.dart';
import '../domain/scan_input_sanitizer.dart';
import '../domain/scan_input_validator.dart';
import '../domain/situationship_enums.dart';
import '../domain/talking_stage_enums.dart';
import 'scanner_form_state.dart';

final scanInputSanitizerProvider = Provider<ScanInputSanitizer>((ref) {
  return const ScanInputSanitizer();
});

final scanInputValidatorProvider = Provider<ScanInputValidator>((ref) {
  return const ScanInputValidator();
});

final scannerFormProvider =
    NotifierProvider.autoDispose<ScannerFormController, ScannerFormState>(
      ScannerFormController.new,
    );

class ScannerFormController extends AutoDisposeNotifier<ScannerFormState> {
  @override
  ScannerFormState build() {
    return const ScannerFormState();
  }

  void updatePersonAName(String value) {
    final sanitized = ref.read(scanInputSanitizerProvider).sanitizeName(value);
    _updateInput(state.input.copyWith(personAName: sanitized));
  }

  void updatePersonBName(String value) {
    final sanitized = ref.read(scanInputSanitizerProvider).sanitizeName(value);
    _updateInput(state.input.copyWith(personBName: sanitized));
  }

  void updatePersonABirthday(DateTime? value) {
    _updateInput(
      state.input.copyWith(
        personABirthday: value,
        clearPersonABirthday: value == null,
      ),
    );
  }

  void updatePersonBBirthday(DateTime? value) {
    _updateInput(
      state.input.copyWith(
        personBBirthday: value,
        clearPersonBBirthday: value == null,
      ),
    );
  }

  void updateRelationshipType(RelationshipType? value) {
    _updateInput(
      state.input.copyWith(
        relationshipType: value,
        clearRelationshipType: value == null,
        clearContactFrequency: value != RelationshipType.crush,
        clearPersonReaction: value != RelationshipType.crush,
        clearSignalClarity: value != RelationshipType.crush,
        clearBlockadeType: value != RelationshipType.crush,
        clearSituationDirection: value != RelationshipType.crush,
        clearContactInitiative: value != RelationshipType.talkingStage,
        clearInterestQuality: value != RelationshipType.talkingStage,
        clearContactConsistency: value != RelationshipType.talkingStage,
        clearTalkingStageBlockade: value != RelationshipType.talkingStage,
        clearTalkingStageDirection: value != RelationshipType.talkingStage,
        clearSituationshipClarity: value != RelationshipType.situationship,
        clearCommitmentAvoidance: value != RelationshipType.situationship,
        clearEmotionalBalance: value != RelationshipType.situationship,
        clearStayReason: value != RelationshipType.situationship,
        clearSituationshipDirection: value != RelationshipType.situationship,
      ),
    );
  }

  void updateCurrentConcern(CurrentConcern? value) {
    _updateInput(
      state.input.copyWith(
        currentConcern: value,
        clearCurrentConcern: value == null,
      ),
    );
  }

  void updateContactFrequency(ContactFrequency? value) {
    _updateInput(
      state.input.copyWith(
        contactFrequency: value,
        clearContactFrequency: value == null,
      ),
    );
  }

  void updatePersonReaction(PersonReaction? value) {
    _updateInput(
      state.input.copyWith(
        personReaction: value,
        clearPersonReaction: value == null,
      ),
    );
  }

  void updateSignalClarity(SignalClarity? value) {
    _updateInput(
      state.input.copyWith(
        signalClarity: value,
        clearSignalClarity: value == null,
      ),
    );
  }

  void updateBlockadeType(BlockadeType? value) {
    _updateInput(
      state.input.copyWith(
        blockadeType: value,
        clearBlockadeType: value == null,
      ),
    );
  }

  void updateSituationDirection(SituationDirection? value) {
    _updateInput(
      state.input.copyWith(
        situationDirection: value,
        clearSituationDirection: value == null,
      ),
    );
  }

  void updateContactInitiative(ContactInitiative? value) {
    _updateInput(
      state.input.copyWith(
        contactInitiative: value,
        clearContactInitiative: value == null,
      ),
    );
  }

  void updateInterestQuality(InterestQuality? value) {
    _updateInput(
      state.input.copyWith(
        interestQuality: value,
        clearInterestQuality: value == null,
      ),
    );
  }

  void updateContactConsistency(ContactConsistency? value) {
    _updateInput(
      state.input.copyWith(
        contactConsistency: value,
        clearContactConsistency: value == null,
      ),
    );
  }

  void updateTalkingStageBlockade(TalkingStageBlockade? value) {
    _updateInput(
      state.input.copyWith(
        talkingStageBlockade: value,
        clearTalkingStageBlockade: value == null,
      ),
    );
  }

  void updateTalkingStageDirection(TalkingStageDirection? value) {
    _updateInput(
      state.input.copyWith(
        talkingStageDirection: value,
        clearTalkingStageDirection: value == null,
      ),
    );
  }

  void updateSituationshipClarity(SituationshipClarity? value) {
    _updateInput(
      state.input.copyWith(
        situationshipClarity: value,
        clearSituationshipClarity: value == null,
      ),
    );
  }

  void updateCommitmentAvoidance(CommitmentAvoidance? value) {
    _updateInput(
      state.input.copyWith(
        commitmentAvoidance: value,
        clearCommitmentAvoidance: value == null,
      ),
    );
  }

  void updateEmotionalBalance(EmotionalBalance? value) {
    _updateInput(
      state.input.copyWith(
        emotionalBalance: value,
        clearEmotionalBalance: value == null,
      ),
    );
  }

  void updateStayReason(StayReason? value) {
    _updateInput(
      state.input.copyWith(stayReason: value, clearStayReason: value == null),
    );
  }

  void updateSituationshipDirection(SituationshipDirection? value) {
    _updateInput(
      state.input.copyWith(
        situationshipDirection: value,
        clearSituationshipDirection: value == null,
      ),
    );
  }

  bool submit(Locale locale) {
    final validationResult = ref
        .read(scanInputValidatorProvider)
        .validate(state.input);

    if (!validationResult.isValid) {
      state = state.copyWith(
        validationResult: validationResult,
        hasSubmitted: true,
      );

      return false;
    }

    final draft = ref
        .read(currentScanDraftFactoryProvider)
        .create(input: state.input, locale: locale);
    ref.read(currentScanDraftProvider.notifier).save(draft);

    state = state.copyWith(
      validationResult: validationResult,
      hasSubmitted: true,
    );

    return true;
  }

  void _updateInput(ScanInput input) {
    final validationResult = state.showErrors
        ? ref.read(scanInputValidatorProvider).validate(input)
        : state.validationResult;

    state = state.copyWith(input: input, validationResult: validationResult);
  }
}
