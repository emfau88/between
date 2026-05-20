import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/attraction_glue_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/friction_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/guidance_summary_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/hidden_imbalance_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/timing_outlook_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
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
  final draftFactory = CurrentScanDraftFactory(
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

  const premiumAssembler = PremiumInsightReportAssembler(
    coreDynamicGenerator: CoreDynamicGenerator(),
    attractionGlueGenerator: AttractionGlueGenerator(),
    frictionGenerator: FrictionGenerator(),
    hiddenImbalanceGenerator: HiddenImbalanceGenerator(),
    timingOutlookGenerator: TimingOutlookGenerator(),
    guidanceSummaryGenerator: GuidanceSummaryGenerator(),
  );

  final baseInputs = <String, ScanInput>{
    'crush': const ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.occasional,
      personReaction: PersonReaction.noticeablyDifferent,
      signalClarity: SignalClarity.ambiguous,
      blockadeType: BlockadeType.unclearStanding,
      situationDirection: SituationDirection.hardToRead,
    ),
    'talking_stage': const ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.mostlyMe,
      interestQuality: InterestQuality.hardToRead,
      contactConsistency: ContactConsistency.comesInWaves,
      talkingStageBlockade: TalkingStageBlockade.unclearIfMutual,
      talkingStageDirection: TalkingStageDirection.hardToRead,
    ),
    'situationship': const ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.situationship,
      situationshipClarity: SituationshipClarity.hintedNotNamed,
      commitmentAvoidance: CommitmentAvoidance.themMore,
      emotionalBalance: EmotionalBalance.iInvestMore,
      stayReason: StayReason.hopingItSelfResolves,
      situationshipDirection: SituationshipDirection.goingInCircles,
    ),
    'breakup_ex': const ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.breakupEx,
      breakupInitiative: BreakupInitiative.theyEndedIt,
      breakupContact: BreakupContact.none,
      breakupUnresolved: BreakupUnresolved.feelingsStillThere,
      breakupEmotionalStand: BreakupEmotionalStand.backAndForth,
      breakupDirection: BreakupDirection.staysUnclear,
    ),
    'relationship': const ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.relationship,
      relationshipChange: RelationshipChange.driftedApart,
      conflictStyle: ConflictStyle.weAvoidIt,
      emotionalCloseness: EmotionalCloseness.fluctuating,
      relationshipDoubt: RelationshipDoubt.oneHasChanged,
      relationshipDirection: RelationshipDirection.hardToRead,
    ),
  };

  for (final entry in baseInputs.entries) {
    test(
      '${entry.key} keeps DE and EN outputs structurally aligned across three variants',
      () {
        for (var variant = 0; variant < 3; variant++) {
          final input = entry.value.copyWith(
            personAName: 'Anna$variant',
            personBName: 'Ben${variant + 1}',
          );
          final deDraft = draftFactory.create(
            input: input,
            locale: const Locale('de'),
          );
          final enDraft = draftFactory.create(
            input: input,
            locale: const Locale('en'),
          );
          final deReport = premiumAssembler.assemble(
            input: input,
            profile: deDraft.signalProfile,
            languageCode: 'de',
          );
          final enReport = premiumAssembler.assemble(
            input: input,
            profile: enDraft.signalProfile,
            languageCode: 'en',
          );

          expect(deDraft.signalProfile, enDraft.signalProfile);
          expect(_teaserFields(deDraft.insightTeaser), hasLength(4));
          expect(_teaserFields(enDraft.insightTeaser), hasLength(4));
          expect(
            deDraft.insightTeaser.lockedItems.length,
            enDraft.insightTeaser.lockedItems.length,
          );
          expect(deReport.sections, hasLength(7));
          expect(enReport.sections, hasLength(7));

          for (final field in _teaserFields(deDraft.insightTeaser)) {
            expect(field.trim(), isNotEmpty);
          }
          for (final field in _teaserFields(enDraft.insightTeaser)) {
            expect(field.trim(), isNotEmpty);
          }

          for (var index = 0; index < deReport.sections.length; index++) {
            final deSection = deReport.sections[index];
            final enSection = enReport.sections[index];

            expect(deSection.title.trim(), isNotEmpty);
            expect(enSection.title.trim(), isNotEmpty);
            expect(deSection.body.trim(), isNotEmpty);
            expect(enSection.body.trim(), isNotEmpty);
          }

          final deAggregate = _aggregate(deDraft.insightTeaser, deReport);
          final enAggregate = _aggregate(enDraft.insightTeaser, enReport);

          expect(deAggregate, isNot(contains('er denkt')));
          expect(deAggregate, isNot(contains('er fühlt')));
          expect(deAggregate, isNot(contains('wahrscheinlich will er')));
          expect(enAggregate, isNot(contains('he thinks')));
          expect(enAggregate, isNot(contains('he feels')));
          expect(enAggregate, isNot(contains('he probably wants')));
          expect(
            RegExp(r'\b(he|him|his|she|her)\b', caseSensitive: false)
                .hasMatch(enAggregate),
            isFalse,
          );
        }
      },
    );
  }
}

List<String> _teaserFields(InsightTeaser teaser) => [
  teaser.headline,
  teaser.tensionLine,
  teaser.potentialLine,
  teaser.lockedHook,
];

String _aggregate(InsightTeaser teaser, PremiumInsightReport report) {
  return [
    teaser.headline,
    teaser.tensionLine,
    teaser.potentialLine,
    teaser.lockedHook,
    ...teaser.lockedItems.expand((item) => [item.title, item.previewText]),
    ...report.sections.expand((section) => [section.title, section.body]),
  ].join(' ');
}
