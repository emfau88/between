import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/generator_version.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/talking_stage_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';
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
      isIn(softenedTemplatesFor(
        family: TemplateKeys.teaserTension,
        input: input,
        profile: draft.signalProfile,
        language: AppLanguage.en,
      )),
    );
    expect(
      draft.insightTeaser.potentialLine,
      isIn(softenedTemplatesFor(
        family: TemplateKeys.teaserPotential,
        input: input,
        profile: draft.signalProfile,
        language: AppLanguage.en,
      )),
    );
    expect(
      draft.insightTeaser.lockedHook,
      isIn(softenedTemplatesFor(
        family: TemplateKeys.teaserLockedHook,
        input: input,
        profile: draft.signalProfile,
        language: AppLanguage.en,
      )),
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
