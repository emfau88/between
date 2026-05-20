import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/breakup_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/crush_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/relationship_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/situationship_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/talking_stage_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/scanner/domain/breakup_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';
import 'package:love_insight_scanner/features/scanner/domain/situationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/talking_stage_enums.dart';

void main() {
  final factory = CurrentScanDraftFactory(
    signalProfileGenerator: const SignalProfileGenerator(
      seedDeriver: ScanSeedDeriver(SeedBuilder()),
      guardrails: SignalProfileGuardrails(),
    ),
    insightTeaserAssembler: const InsightTeaserAssembler(
      TeaserLineGenerators(),
      LockedTeaserItemsGenerator(),
    ),
    coreDynamicGenerator: const CoreDynamicGenerator(),
  );

  test('crush create sets only crush-specific bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.regular,
      personReaction: PersonReaction.noticeablyDifferent,
      signalClarity: SignalClarity.clearlyPositive,
      blockadeType: BlockadeType.selfHesitation,
      situationDirection: SituationDirection.slowlyMoving,
    );

    final profile = factory
        .create(input: input, locale: const Locale('de'))
        .signalProfile;

    expect(profile.visibilityBand, VisibilityBand.high);
    expect(profile.signalBand, SignalStrengthBand.high);
    expect(profile.blockadeBand, BlockadeBand.self);
    expect(profile.directionBand, DirectionBand.moving);
    _expectTalkingStageBandsNull(profile);
    _expectSituationshipBandsNull(profile);
  });

  test('talking stage create sets only talking-stage-specific bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.mostlyMe,
      interestQuality: InterestQuality.hardToRead,
      contactConsistency: ContactConsistency.comesInWaves,
      talkingStageBlockade: TalkingStageBlockade.unclearIfMutual,
      talkingStageDirection: TalkingStageDirection.movingForward,
    );

    final profile = factory
        .create(input: input, locale: const Locale('en'))
        .signalProfile;

    expect(profile.initiativeBand, InitiativeBand.me);
    expect(profile.interestBand, InterestBand.unclear);
    expect(profile.consistencyBand, ConsistencyBand.waves);
    expect(profile.talkingStageBlockadeBand, TalkingStageBlockadeBand.unclear);
    expect(profile.talkingStageDirectionBand, TalkingStageDirectionBand.moving);
    _expectCrushBandsNull(profile);
    _expectSituationshipBandsNull(profile);
  });

  test('situationship create sets only situationship-specific bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.situationship,
      situationshipClarity: SituationshipClarity.hintedNotNamed,
      commitmentAvoidance: CommitmentAvoidance.bothAvoiding,
      emotionalBalance: EmotionalBalance.roughlyEqual,
      stayReason: StayReason.connectionFeelsReal,
      situationshipDirection: SituationshipDirection.slowlyMoving,
    );

    final profile = factory
        .create(input: input, locale: const Locale('de'))
        .signalProfile;

    expect(profile.clarityBand, ClarityBand.hinted);
    expect(profile.avoidanceBand, AvoidanceBand.both);
    expect(profile.balanceBand, BalanceBand.equal);
    expect(profile.stayBand, StayBand.connection);
    expect(
      profile.situationshipDirectionBand,
      SituationshipDirectionBand.moving,
    );
    _expectCrushBandsNull(profile);
    _expectTalkingStageBandsNull(profile);
  });

  test('dating create leaves all setting-specific bands null', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.dating,
      contactFrequency: ContactFrequency.regular,
      personReaction: PersonReaction.noticeablyDifferent,
      signalClarity: SignalClarity.clearlyPositive,
      blockadeType: BlockadeType.selfHesitation,
      situationDirection: SituationDirection.slowlyMoving,
      contactInitiative: ContactInitiative.mostlyThem,
      interestQuality: InterestQuality.feelsGenuine,
      contactConsistency: ContactConsistency.stable,
      talkingStageBlockade: TalkingStageBlockade.oneKeepsDistance,
      talkingStageDirection: TalkingStageDirection.movingForward,
      situationshipClarity: SituationshipClarity.bothKnow,
      commitmentAvoidance: CommitmentAvoidance.meMore,
      emotionalBalance: EmotionalBalance.theyInvestMore,
      stayReason: StayReason.hopingItSelfResolves,
      situationshipDirection: SituationshipDirection.slowlyMoving,
    );

    final profile = factory
        .create(input: input, locale: const Locale('en'))
        .signalProfile;

    _expectCrushBandsNull(profile);
    _expectTalkingStageBandsNull(profile);
    _expectSituationshipBandsNull(profile);
    _expectBreakupBandsNull(profile);
    _expectRelationshipBandsNull(profile);
  });

  test('breakup create sets only breakup-specific bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.breakupEx,
      breakupInitiative: BreakupInitiative.theyEndedIt,
      breakupContact: BreakupContact.none,
      breakupUnresolved: BreakupUnresolved.feelingsStillThere,
      breakupEmotionalStand: BreakupEmotionalStand.wantItBack,
      breakupDirection: BreakupDirection.pullingMeBack,
    );

    final profile = factory
        .create(input: input, locale: const Locale('de'))
        .signalProfile;

    expect(profile.breakupInitiativeBand, BreakupInitiativeBand.them);
    expect(profile.breakupContactBand, BreakupContactBand.none);
    expect(profile.breakupUnresolvedBand, BreakupUnresolvedBand.feelings);
    expect(profile.breakupEmotionalBand, BreakupEmotionalBand.wantBack);
    expect(profile.breakupDirectionBand, BreakupDirectionBand.pulling);
    _expectCrushBandsNull(profile);
    _expectTalkingStageBandsNull(profile);
    _expectSituationshipBandsNull(profile);
    _expectRelationshipBandsNull(profile);
  });

  test('relationship create sets only relationship-specific bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.relationship,
      relationshipChange: RelationshipChange.stable,
      conflictStyle: ConflictStyle.weAddressIt,
      emotionalCloseness: EmotionalCloseness.closeAndConnected,
      relationshipDoubt: RelationshipDoubt.sameDirection,
      relationshipDirection: RelationshipDirection.workingOnIt,
    );

    final profile = factory
        .create(input: input, locale: const Locale('en'))
        .signalProfile;

    expect(profile.stabilityBand, StabilityBand.stable);
    expect(profile.conflictBand, ConflictBand.addressed);
    expect(profile.closenessBand, ClosenessBand.close);
    expect(profile.doubtBand, DoubtBand.aligned);
    expect(
      profile.relationshipDirectionBand,
      RelationshipDirectionBand.working,
    );
    _expectCrushBandsNull(profile);
    _expectTalkingStageBandsNull(profile);
    _expectSituationshipBandsNull(profile);
    _expectBreakupBandsNull(profile);
  });
}

void _expectCrushBandsNull(SignalProfile profile) {
  expect(profile.visibilityBand, isNull);
  expect(profile.signalBand, isNull);
  expect(profile.blockadeBand, isNull);
  expect(profile.directionBand, isNull);
}

void _expectTalkingStageBandsNull(SignalProfile profile) {
  expect(profile.initiativeBand, isNull);
  expect(profile.interestBand, isNull);
  expect(profile.consistencyBand, isNull);
  expect(profile.talkingStageBlockadeBand, isNull);
  expect(profile.talkingStageDirectionBand, isNull);
}

void _expectSituationshipBandsNull(SignalProfile profile) {
  expect(profile.clarityBand, isNull);
  expect(profile.avoidanceBand, isNull);
  expect(profile.balanceBand, isNull);
  expect(profile.stayBand, isNull);
  expect(profile.situationshipDirectionBand, isNull);
}

void _expectBreakupBandsNull(SignalProfile profile) {
  expect(profile.breakupInitiativeBand, isNull);
  expect(profile.breakupContactBand, isNull);
  expect(profile.breakupUnresolvedBand, isNull);
  expect(profile.breakupEmotionalBand, isNull);
  expect(profile.breakupDirectionBand, isNull);
}

void _expectRelationshipBandsNull(SignalProfile profile) {
  expect(profile.stabilityBand, isNull);
  expect(profile.conflictBand, isNull);
  expect(profile.closenessBand, isNull);
  expect(profile.doubtBand, isNull);
  expect(profile.relationshipDirectionBand, isNull);
}
