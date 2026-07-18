import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/breakup_profile_bands.dart';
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
import 'package:love_insight_scanner/features/scanner/domain/breakup_enums.dart';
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

  test('breakup input maps into breakup profile bands', () {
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

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.generatorVersion, insightGeneratorVersion);
    expect(
      draft.signalProfile.breakupInitiativeBand,
      BreakupInitiativeBand.them,
    );
    expect(draft.signalProfile.breakupContactBand, BreakupContactBand.none);
    expect(
      draft.signalProfile.breakupUnresolvedBand,
      BreakupUnresolvedBand.feelings,
    );
    expect(
      draft.signalProfile.breakupEmotionalBand,
      BreakupEmotionalBand.wantBack,
    );
    expect(
      draft.signalProfile.breakupDirectionBand,
      BreakupDirectionBand.pulling,
    );
  });

  test('breakup teaser uses breakup-specific combo text', () {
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

  test('non-breakup input does not carry breakup bands', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.dating,
      breakupInitiative: BreakupInitiative.theyEndedIt,
      breakupContact: BreakupContact.regular,
      breakupUnresolved: BreakupUnresolved.feelingsStillThere,
      breakupEmotionalStand: BreakupEmotionalStand.wantItBack,
      breakupDirection: BreakupDirection.pullingMeBack,
    );

    final draft = factory.create(input: input, locale: const Locale('de'));

    expect(draft.signalProfile.breakupInitiativeBand, isNull);
    expect(draft.signalProfile.breakupContactBand, isNull);
    expect(draft.signalProfile.breakupUnresolvedBand, isNull);
    expect(draft.signalProfile.breakupEmotionalBand, isNull);
    expect(draft.signalProfile.breakupDirectionBand, isNull);
  });
}
