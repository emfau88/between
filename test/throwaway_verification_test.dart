// WEGWERF-TEST: End-zu-End-Verifikation Scoring + Texte. Wird nach dem
// Funktionstest wieder gelöscht.
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/current_scan_draft_factory.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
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
  const generator = SignalProfileGenerator(
    seedDeriver: ScanSeedDeriver(SeedBuilder()),
    guardrails: SignalProfileGuardrails(),
  );
  const factory = CurrentScanDraftFactory(
    signalProfileGenerator: generator,
    insightTeaserAssembler: InsightTeaserAssembler(
      TeaserLineGenerators(),
      LockedTeaserItemsGenerator(),
    ),
    coreDynamicGenerator: CoreDynamicGenerator(),
  );
  const premiumAssembler = PremiumInsightReportAssembler(
    coreDynamicGenerator: CoreDynamicGenerator(),
    attractionGlueGenerator: AttractionGlueGenerator(),
    frictionGenerator: FrictionGenerator(),
    hiddenImbalanceGenerator: HiddenImbalanceGenerator(),
    timingOutlookGenerator: TimingOutlookGenerator(),
    guidanceSummaryGenerator: GuidanceSummaryGenerator(),
  );

  final pairs = <String, (ScanInput, ScanInput)>{
    'crush': (
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.crush,
        contactFrequency: ContactFrequency.regular,
        personReaction: PersonReaction.noticeablyDifferent,
        signalClarity: SignalClarity.clearlyPositive,
        blockadeType: BlockadeType.selfHesitation,
        situationDirection: SituationDirection.slowlyMoving,
      ),
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.crush,
        contactFrequency: ContactFrequency.none,
        personReaction: PersonReaction.noReaction,
        signalClarity: SignalClarity.nothing,
        blockadeType: BlockadeType.barelyKnow,
        situationDirection: SituationDirection.notMoving,
      ),
    ),
    'talkingStage': (
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.talkingStage,
        contactInitiative: ContactInitiative.roughlyEqual,
        interestQuality: InterestQuality.feelsGenuine,
        contactConsistency: ContactConsistency.stable,
        talkingStageBlockade: TalkingStageBlockade.tooLittleKnowledge,
        talkingStageDirection: TalkingStageDirection.movingForward,
      ),
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.talkingStage,
        contactInitiative: ContactInitiative.mostlyMe,
        interestQuality: InterestQuality.reserved,
        contactConsistency: ContactConsistency.keepsBreaking,
        talkingStageBlockade: TalkingStageBlockade.oneKeepsDistance,
        talkingStageDirection: TalkingStageDirection.stagnating,
      ),
    ),
    'situationship': (
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.situationship,
        situationshipClarity: SituationshipClarity.bothKnow,
        commitmentAvoidance: CommitmentAvoidance.meMore,
        emotionalBalance: EmotionalBalance.roughlyEqual,
        stayReason: StayReason.connectionFeelsReal,
        situationshipDirection: SituationshipDirection.slowlyMoving,
      ),
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Mila',
        relationshipType: RelationshipType.situationship,
        situationshipClarity: SituationshipClarity.neverSpoken,
        commitmentAvoidance: CommitmentAvoidance.themMore,
        emotionalBalance: EmotionalBalance.iInvestMore,
        stayReason: StayReason.fearOfLosingIt,
        situationshipDirection: SituationshipDirection.goingInCircles,
      ),
    ),
    'breakupEx': (
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        relationshipType: RelationshipType.breakupEx,
        breakupInitiative: BreakupInitiative.theyEndedIt,
        breakupContact: BreakupContact.regular,
        breakupUnresolved: BreakupUnresolved.feelingsStillThere,
        breakupEmotionalStand: BreakupEmotionalStand.wantItBack,
        breakupDirection: BreakupDirection.pullingMeBack,
      ),
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        relationshipType: RelationshipType.breakupEx,
        breakupInitiative: BreakupInitiative.mutual,
        breakupContact: BreakupContact.none,
        breakupUnresolved: BreakupUnresolved.nothingReally,
        breakupEmotionalStand: BreakupEmotionalStand.movingOn,
        breakupDirection: BreakupDirection.becomingClearer,
      ),
    ),
    'relationship': (
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        relationshipType: RelationshipType.relationship,
        relationshipChange: RelationshipChange.stable,
        conflictStyle: ConflictStyle.weAddressIt,
        emotionalCloseness: EmotionalCloseness.closeAndConnected,
        relationshipDoubt: RelationshipDoubt.sameDirection,
        relationshipDirection: RelationshipDirection.workingOnIt,
      ),
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        relationshipType: RelationshipType.relationship,
        relationshipChange: RelationshipChange.concreteTensions,
        conflictStyle: ConflictStyle.escalatesOrLingers,
        emotionalCloseness: EmotionalCloseness.clearlyDistant,
        relationshipDoubt: RelationshipDoubt.oneHasChanged,
        relationshipDirection: RelationshipDirection.slowlyDrifting,
      ),
    ),
  };

  String teaserBlob(InsightTeaser t) =>
      [t.headline, t.tensionLine, t.potentialLine, t.lockedHook].join('\n');

  for (final locale in const [Locale('de'), Locale('en')]) {
    for (final entry in pairs.entries) {
      test(
        '${entry.key} (${locale.languageCode}): opposite answers give '
        'different teaser texts and premium sections',
        () {
          final (positive, negative) = entry.value;
          final posDraft = factory.create(input: positive, locale: locale);
          final negDraft = factory.create(input: negative, locale: locale);

          expect(
            teaserBlob(posDraft.insightTeaser),
            isNot(equals(teaserBlob(negDraft.insightTeaser))),
            reason: 'teaser must differ for opposite answers',
          );

          final posReport = premiumAssembler.assemble(
            input: positive,
            profile: posDraft.signalProfile,
            languageCode: locale.languageCode,
          );
          final negReport = premiumAssembler.assemble(
            input: negative,
            profile: negDraft.signalProfile,
            languageCode: locale.languageCode,
          );

          final posSections = [
            posReport.coreDynamic.body,
            posReport.attractionGlue.body,
            posReport.friction.body,
            posReport.hiddenImbalance.body,
            posReport.timingOutlook.body,
            posReport.guidance.body,
            posReport.redGreenSummary.body,
          ];
          final negSections = [
            negReport.coreDynamic.body,
            negReport.attractionGlue.body,
            negReport.friction.body,
            negReport.hiddenImbalance.body,
            negReport.timingOutlook.body,
            negReport.guidance.body,
            negReport.redGreenSummary.body,
          ];

          for (final body in [...posSections, ...negSections]) {
            expect(body.trim(), isNotEmpty);
          }

          var differing = 0;
          for (var i = 0; i < posSections.length; i++) {
            if (posSections[i] != negSections[i]) differing++;
          }
          expect(
            differing,
            greaterThanOrEqualTo(4),
            reason:
                'at least 4 of 7 premium sections should differ for '
                'opposite answers (got $differing)',
          );
        },
      );
    }
  }

  test('same answers, different names: texts stay in same family', () {
    final (positive, _) = pairs['crush']!;
    const locale = Locale('de');
    final a = factory.create(input: positive, locale: locale);
    final b = factory.create(
      input: positive.copyWith(
        personAName: 'Charlotte',
        personBName: 'Sebastian',
      ),
      locale: locale,
    );

    int scoreSpread(int x, int y) => (x - y).abs();
    expect(
      scoreSpread(a.signalProfile.attraction, b.signalProfile.attraction),
      lessThanOrEqualTo(12),
    );
    expect(
      scoreSpread(a.signalProfile.futurePull, b.signalProfile.futurePull),
      lessThanOrEqualTo(12),
    );
  });

  test('dating: scores are near-constant because there are no questions', () {
    const base = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.dating,
    );
    final other = base.copyWith(personAName: 'Lea', personBName: 'Tom');

    final p1 = generator.generate(base);
    final p2 = generator.generate(other);

    // Nur Seed-Rauschen (±4 pro Dimension) unterscheidet Dating-Scans.
    for (final delta in [
      (p1.attraction - p2.attraction).abs(),
      (p1.emotionalAlignment - p2.emotionalAlignment).abs(),
      (p1.tension - p2.tension).abs(),
      (p1.futurePull - p2.futurePull).abs(),
    ]) {
      expect(delta, lessThanOrEqualTo(8));
    }
  });
}
