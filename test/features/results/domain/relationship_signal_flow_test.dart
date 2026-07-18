import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/generator_version.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/relationship_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_enums.dart';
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

  test('relationship input maps into relationship profile bands', () {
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

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.generatorVersion, insightGeneratorVersion);
    expect(draft.signalProfile.stabilityBand, StabilityBand.stable);
    expect(draft.signalProfile.conflictBand, ConflictBand.addressed);
    expect(draft.signalProfile.closenessBand, ClosenessBand.close);
    expect(draft.signalProfile.doubtBand, DoubtBand.aligned);
    expect(
      draft.signalProfile.relationshipDirectionBand,
      RelationshipDirectionBand.working,
    );
  });

  test('relationship teaser uses relationship-specific combo text', () {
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

  test('non-relationship input does not carry relationship bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.dating,
      relationshipChange: RelationshipChange.concreteTensions,
      conflictStyle: ConflictStyle.escalatesOrLingers,
      emotionalCloseness: EmotionalCloseness.clearlyDistant,
      relationshipDoubt: RelationshipDoubt.oneHasChanged,
      relationshipDirection: RelationshipDirection.slowlyDrifting,
    );

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.signalProfile.stabilityBand, isNull);
    expect(draft.signalProfile.conflictBand, isNull);
    expect(draft.signalProfile.closenessBand, isNull);
    expect(draft.signalProfile.doubtBand, isNull);
    expect(draft.signalProfile.relationshipDirectionBand, isNull);
  });
}
