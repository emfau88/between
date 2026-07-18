import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/crush_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/generator_version.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';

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

  test('crush input maps into crush profile bands', () {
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

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.generatorVersion, insightGeneratorVersion);
    expect(draft.signalProfile.visibilityBand, VisibilityBand.high);
    expect(draft.signalProfile.signalBand, SignalStrengthBand.high);
    expect(draft.signalProfile.blockadeBand, BlockadeBand.self);
    expect(draft.signalProfile.directionBand, DirectionBand.moving);
  });

  test('crush teaser uses crush-specific tension text', () {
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
    expect(
      draft.insightTeaser.potentialLine,
      isIn(softenedTemplatesFor(
        family: TemplateKeys.teaserPotential,
        input: input,
        profile: draft.signalProfile,
        language: AppLanguage.de,
      )),
    );
    expect(
      draft.insightTeaser.lockedHook,
      isIn(softenedTemplatesFor(
        family: TemplateKeys.teaserLockedHook,
        input: input,
        profile: draft.signalProfile,
        language: AppLanguage.de,
      )),
    );
  });

  test('non-crush input does not carry crush bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.dating,
      contactFrequency: ContactFrequency.regular,
      personReaction: PersonReaction.noticeablyDifferent,
      signalClarity: SignalClarity.clearlyPositive,
      blockadeType: BlockadeType.selfHesitation,
      situationDirection: SituationDirection.slowlyMoving,
    );

    final draft = factory.create(input: input, locale: const Locale('en'));

    expect(draft.signalProfile.visibilityBand, isNull);
    expect(draft.signalProfile.signalBand, isNull);
    expect(draft.signalProfile.blockadeBand, isNull);
    expect(draft.signalProfile.directionBand, isNull);
  });

  test(
    'crush with no crush questions uses crush fallback not generic text',
    () {
      const input = ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.crush,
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
      expect(
        draft.insightTeaser.tensionLine,
        isNot(contains('unausgesprochen zwischen euch stehen bleibt')),
      );
    },
  );
}
