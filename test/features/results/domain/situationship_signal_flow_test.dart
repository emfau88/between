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
import 'package:love_insight_scanner/features/results/domain/situationship_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';
import 'package:love_insight_scanner/features/scanner/domain/situationship_enums.dart';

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

  test('situationship input maps into situationship profile bands', () {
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

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.generatorVersion, insightGeneratorVersion);
    expect(draft.signalProfile.clarityBand, ClarityBand.hinted);
    expect(draft.signalProfile.avoidanceBand, AvoidanceBand.both);
    expect(draft.signalProfile.balanceBand, BalanceBand.equal);
    expect(draft.signalProfile.stayBand, StayBand.connection);
    expect(
      draft.signalProfile.situationshipDirectionBand,
      SituationshipDirectionBand.moving,
    );
  });

  test('situationship teaser uses situationship-specific combo text', () {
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

  test('non-situationship input does not carry situationship bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.relationship,
      situationshipClarity: SituationshipClarity.bothKnow,
      commitmentAvoidance: CommitmentAvoidance.meMore,
      emotionalBalance: EmotionalBalance.theyInvestMore,
      stayReason: StayReason.hopingItSelfResolves,
      situationshipDirection: SituationshipDirection.hardToGrasp,
    );

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.signalProfile.clarityBand, isNull);
    expect(draft.signalProfile.avoidanceBand, isNull);
    expect(draft.signalProfile.balanceBand, isNull);
    expect(draft.signalProfile.stayBand, isNull);
    expect(draft.signalProfile.situationshipDirectionBand, isNull);
  });
}
