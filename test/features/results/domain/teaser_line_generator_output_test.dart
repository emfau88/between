import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';
import 'package:love_insight_scanner/features/scanner/domain/breakup_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';
import 'package:love_insight_scanner/features/scanner/domain/situationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/talking_stage_enums.dart';

import 'template_test_helpers.dart';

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

  test('crush teaser lines are non-empty in de and en', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.none,
      personReaction: PersonReaction.noReaction,
      signalClarity: SignalClarity.nothing,
      blockadeType: BlockadeType.barelyKnow,
      situationDirection: SituationDirection.notMoving,
    );

    _expectLocalizedTeaserLines(factory: factory, input: input);
  });

  test('talking stage teaser lines are non-empty in de and en', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.roughlyEqual,
      interestQuality: InterestQuality.hardToRead,
      contactConsistency: ContactConsistency.comesInWaves,
      talkingStageBlockade: TalkingStageBlockade.unclearIfMutual,
      talkingStageDirection: TalkingStageDirection.hardToRead,
    );

    _expectLocalizedTeaserLines(factory: factory, input: input);
  });

  test('situationship teaser lines are non-empty in de and en', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.situationship,
      situationshipClarity: SituationshipClarity.neverSpoken,
      commitmentAvoidance: CommitmentAvoidance.themMore,
      emotionalBalance: EmotionalBalance.iInvestMore,
      stayReason: StayReason.fearOfLosingIt,
      situationshipDirection: SituationshipDirection.goingInCircles,
    );

    _expectLocalizedTeaserLines(factory: factory, input: input);
  });

  test('breakup teaser lines are non-empty in de and en', () {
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

    _expectLocalizedTeaserLines(factory: factory, input: input);
  });

  test('relationship teaser lines are non-empty in de and en', () {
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

    _expectLocalizedTeaserLines(factory: factory, input: input);
  });

  test('talking stage output matches the current deterministic copy set', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.roughlyEqual,
      interestQuality: InterestQuality.hardToRead,
      contactConsistency: ContactConsistency.comesInWaves,
      talkingStageBlockade: TalkingStageBlockade.unclearIfMutual,
      talkingStageDirection: TalkingStageDirection.hardToRead,
    );

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(
      draft.insightTeaser.tensionLine,
      isIn(softenedTemplatesFor(
        family: TemplateKeys.teaserTension,
        input: input,
        profile: draft.signalProfile,
        language: AppLanguage.de,
      )),
    );
  });

  test('crush output does not contain situationship-specific combo text', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.none,
      personReaction: PersonReaction.noReaction,
      signalClarity: SignalClarity.nothing,
      blockadeType: BlockadeType.barelyKnow,
      situationDirection: SituationDirection.notMoving,
    );

    final teaser = factory
        .create(input: input, locale: const Locale('en'))
        .insightTeaser;

    expect(
      teaser.tensionLine,
      isNot(contains('You have never clearly named what this is')),
    );
  });

  test(
    'situationship output does not contain talking-stage-specific combo text',
    () {
      const input = ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.situationship,
        situationshipClarity: SituationshipClarity.neverSpoken,
        commitmentAvoidance: CommitmentAvoidance.themMore,
        emotionalBalance: EmotionalBalance.iInvestMore,
        stayReason: StayReason.fearOfLosingIt,
        situationshipDirection: SituationshipDirection.goingInCircles,
      );

      final teaser = factory
          .create(input: input, locale: const Locale('de'))
          .insightTeaser;

      expect(teaser.tensionLine, isNot(contains('Du haeltst das am Laufen')));
    },
  );
}

void _expectLocalizedTeaserLines({
  required CurrentScanDraftFactory factory,
  required ScanInput input,
}) {
  final draftDe = factory.create(input: input, locale: const Locale('de'));
  final draftEn = factory.create(input: input, locale: const Locale('en'));

  expect(draftDe.insightTeaser.tensionLine, isNotEmpty);
  expect(draftDe.insightTeaser.potentialLine, isNotEmpty);
  expect(draftDe.insightTeaser.lockedHook, isNotEmpty);
  expect(draftEn.insightTeaser.tensionLine, isNotEmpty);
  expect(draftEn.insightTeaser.potentialLine, isNotEmpty);
  expect(draftEn.insightTeaser.lockedHook, isNotEmpty);
}
