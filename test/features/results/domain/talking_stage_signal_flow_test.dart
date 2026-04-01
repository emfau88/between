import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/generator_version.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/talking_stage_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';
import 'package:love_insight_scanner/features/scanner/domain/talking_stage_enums.dart';

void main() {
  const factory = CurrentScanDraftFactory(
    signalProfileGenerator: SignalProfileGenerator(
      seedDeriver: ScanSeedDeriver(SeedBuilder()),
      guardrails: SignalProfileGuardrails(),
    ),
    insightTeaserAssembler: InsightTeaserAssembler(
      TeaserLineGenerators(),
      LockedTeaserItemsGenerator(),
    ),
  );

  test('talking stage input maps into talking stage profile bands', () {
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

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.generatorVersion, insightGeneratorVersion);
    expect(draft.signalProfile.initiativeBand, InitiativeBand.me);
    expect(draft.signalProfile.interestBand, InterestBand.unclear);
    expect(draft.signalProfile.consistencyBand, ConsistencyBand.waves);
    expect(
      draft.signalProfile.talkingStageBlockadeBand,
      TalkingStageBlockadeBand.unclear,
    );
    expect(
      draft.signalProfile.talkingStageDirectionBand,
      TalkingStageDirectionBand.moving,
    );
  });

  test('talking stage teaser uses talking stage-specific combo text', () {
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

    final draft = factory.create(input: input, locale: const Locale('en'));

    expect(
      draft.insightTeaser.tensionLine,
      contains('You are moving toward each other - but not evenly.'),
    );
    expect(
      draft.insightTeaser.potentialLine,
      contains('The potential is real - but it depends on one clear moment.'),
    );
    expect(
      draft.insightTeaser.lockedHook,
      contains('What stays locked is the deeper read on which signals'),
    );
  });

  test('non-talking-stage input does not carry talking stage bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.dating,
      contactInitiative: ContactInitiative.mostlyThem,
      interestQuality: InterestQuality.feelsGenuine,
      contactConsistency: ContactConsistency.stable,
      talkingStageBlockade: TalkingStageBlockade.tooLittleKnowledge,
      talkingStageDirection: TalkingStageDirection.movingForward,
    );

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.signalProfile.initiativeBand, isNull);
    expect(draft.signalProfile.interestBand, isNull);
    expect(draft.signalProfile.consistencyBand, isNull);
    expect(draft.signalProfile.talkingStageBlockadeBand, isNull);
    expect(draft.signalProfile.talkingStageDirectionBand, isNull);
  });
}
