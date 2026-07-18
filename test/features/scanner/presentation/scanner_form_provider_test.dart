import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/scanner/domain/breakup_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/situationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/talking_stage_enums.dart';
import 'package:love_insight_scanner/features/scanner/presentation/scanner_form_provider.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test('switching from crush to talking stage clears crush fields', () {
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    final controller = container.read(scannerFormProvider.notifier);

    controller.updateRelationshipType(RelationshipType.crush);
    controller.updateContactFrequency(ContactFrequency.regular);
    controller.updatePersonReaction(PersonReaction.noticeablyDifferent);
    controller.updateSignalClarity(SignalClarity.clearlyPositive);
    controller.updateBlockadeType(BlockadeType.selfHesitation);
    controller.updateSituationDirection(SituationDirection.slowlyMoving);

    controller.updateRelationshipType(RelationshipType.talkingStage);

    final input = container.read(scannerFormProvider).input;
    expect(input.contactFrequency, isNull);
    expect(input.personReaction, isNull);
    expect(input.signalClarity, isNull);
    expect(input.blockadeType, isNull);
    expect(input.situationDirection, isNull);
  });

  test(
    'switching from talking stage to situationship clears talking stage fields',
    () {
      final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
      addTearDown(container.dispose);
      final controller = container.read(scannerFormProvider.notifier);

      controller.updateRelationshipType(RelationshipType.talkingStage);
      controller.updateContactInitiative(ContactInitiative.mostlyMe);
      controller.updateInterestQuality(InterestQuality.hardToRead);
      controller.updateContactConsistency(ContactConsistency.comesInWaves);
      controller.updateTalkingStageBlockade(
        TalkingStageBlockade.unclearIfMutual,
      );
      controller.updateTalkingStageDirection(
        TalkingStageDirection.movingForward,
      );

      controller.updateRelationshipType(RelationshipType.situationship);

      final input = container.read(scannerFormProvider).input;
      expect(input.contactInitiative, isNull);
      expect(input.interestQuality, isNull);
      expect(input.contactConsistency, isNull);
      expect(input.talkingStageBlockade, isNull);
      expect(input.talkingStageDirection, isNull);
    },
  );

  test('switching from situationship to crush clears situationship fields', () {
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    final controller = container.read(scannerFormProvider.notifier);

    controller.updateRelationshipType(RelationshipType.situationship);
    controller.updateSituationshipClarity(SituationshipClarity.bothKnow);
    controller.updateCommitmentAvoidance(CommitmentAvoidance.meMore);
    controller.updateEmotionalBalance(EmotionalBalance.theyInvestMore);
    controller.updateStayReason(StayReason.hopingItSelfResolves);
    controller.updateSituationshipDirection(
      SituationshipDirection.slowlyMoving,
    );

    controller.updateRelationshipType(RelationshipType.crush);

    final input = container.read(scannerFormProvider).input;
    expect(input.situationshipClarity, isNull);
    expect(input.commitmentAvoidance, isNull);
    expect(input.emotionalBalance, isNull);
    expect(input.stayReason, isNull);
    expect(input.situationshipDirection, isNull);
  });

  test('switching from crush to dating clears all setting-specific fields', () {
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    final controller = container.read(scannerFormProvider.notifier);

    controller.updateRelationshipType(RelationshipType.crush);
    controller.updateContactFrequency(ContactFrequency.regular);
    controller.updatePersonReaction(PersonReaction.noticeablyDifferent);
    controller.updateSignalClarity(SignalClarity.clearlyPositive);
    controller.updateBlockadeType(BlockadeType.selfHesitation);
    controller.updateSituationDirection(SituationDirection.slowlyMoving);

    controller.updateRelationshipType(RelationshipType.dating);

    final input = container.read(scannerFormProvider).input;
    expect(input.contactFrequency, isNull);
    expect(input.personReaction, isNull);
    expect(input.signalClarity, isNull);
    expect(input.blockadeType, isNull);
    expect(input.situationDirection, isNull);
    expect(input.contactInitiative, isNull);
    expect(input.interestQuality, isNull);
    expect(input.contactConsistency, isNull);
    expect(input.talkingStageBlockade, isNull);
    expect(input.talkingStageDirection, isNull);
    expect(input.situationshipClarity, isNull);
    expect(input.commitmentAvoidance, isNull);
    expect(input.emotionalBalance, isNull);
    expect(input.stayReason, isNull);
    expect(input.situationshipDirection, isNull);
    expect(input.breakupInitiative, isNull);
    expect(input.breakupContact, isNull);
    expect(input.breakupUnresolved, isNull);
    expect(input.breakupEmotionalStand, isNull);
    expect(input.breakupDirection, isNull);
    expect(input.relationshipChange, isNull);
    expect(input.conflictStyle, isNull);
    expect(input.emotionalCloseness, isNull);
    expect(input.relationshipDoubt, isNull);
    expect(input.relationshipDirection, isNull);
  });

  test('switching from breakup to relationship clears breakup fields', () {
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    final controller = container.read(scannerFormProvider.notifier);

    controller.updateRelationshipType(RelationshipType.breakupEx);
    controller.updateBreakupInitiative(BreakupInitiative.theyEndedIt);
    controller.updateBreakupContact(BreakupContact.regular);
    controller.updateBreakupUnresolved(BreakupUnresolved.feelingsStillThere);
    controller.updateBreakupEmotionalStand(BreakupEmotionalStand.wantItBack);
    controller.updateBreakupDirection(BreakupDirection.pullingMeBack);

    controller.updateRelationshipType(RelationshipType.relationship);

    final input = container.read(scannerFormProvider).input;
    expect(input.breakupInitiative, isNull);
    expect(input.breakupContact, isNull);
    expect(input.breakupUnresolved, isNull);
    expect(input.breakupEmotionalStand, isNull);
    expect(input.breakupDirection, isNull);
  });

  test('switching from relationship to breakup clears relationship fields', () {
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    final controller = container.read(scannerFormProvider.notifier);

    controller.updateRelationshipType(RelationshipType.relationship);
    controller.updateRelationshipChange(RelationshipChange.stable);
    controller.updateConflictStyle(ConflictStyle.weAddressIt);
    controller.updateEmotionalCloseness(EmotionalCloseness.closeAndConnected);
    controller.updateRelationshipDoubt(RelationshipDoubt.sameDirection);
    controller.updateRelationshipDirection(RelationshipDirection.workingOnIt);

    controller.updateRelationshipType(RelationshipType.breakupEx);

    final input = container.read(scannerFormProvider).input;
    expect(input.relationshipChange, isNull);
    expect(input.conflictStyle, isNull);
    expect(input.emotionalCloseness, isNull);
    expect(input.relationshipDoubt, isNull);
    expect(input.relationshipDirection, isNull);
  });
}
