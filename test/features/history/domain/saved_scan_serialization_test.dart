import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/history/domain/saved_scan.dart';
import 'package:love_insight_scanner/features/results/domain/crush_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_item.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_section.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/situationship_profile_bands.dart';
import 'package:love_insight_scanner/features/results/domain/talking_stage_profile_bands.dart';
import 'package:love_insight_scanner/features/scanner/domain/crush_signal_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/current_concern.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/situationship_enums.dart';
import 'package:love_insight_scanner/features/scanner/domain/talking_stage_enums.dart';

void main() {
  test('saved scan round-trips with all serialized fields populated', () {
    final original = SavedScan(
      id: 'scan_full',
      timestampIso8601: '2026-04-01T08:15:30.000Z',
      localeCode: 'de',
      input: ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        personABirthday: DateTime(1993, 5, 17),
        personBBirthday: DateTime(1991, 8, 9),
        relationshipType: RelationshipType.situationship,
        currentConcern: CurrentConcern.mixedSignals,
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
        stayReason: StayReason.connectionFeelsReal,
        situationshipDirection: SituationshipDirection.slowlyMoving,
      ),
      signalProfile: SignalProfile(
        seed: 77,
        generatorVersion: 'mvp_v1',
        attraction: 81,
        emotionalAlignment: 64,
        tension: 52,
        trustFriction: 43,
        futurePull: 72,
        imbalance: 29,
        visibilityBand: VisibilityBand.high,
        signalBand: SignalStrengthBand.high,
        blockadeBand: BlockadeBand.self,
        directionBand: DirectionBand.moving,
        initiativeBand: InitiativeBand.them,
        interestBand: InterestBand.genuine,
        consistencyBand: ConsistencyBand.stable,
        talkingStageBlockadeBand: TalkingStageBlockadeBand.distanced,
        talkingStageDirectionBand: TalkingStageDirectionBand.moving,
        clarityBand: ClarityBand.known,
        avoidanceBand: AvoidanceBand.me,
        balanceBand: BalanceBand.themMore,
        stayBand: StayBand.connection,
        situationshipDirectionBand: SituationshipDirectionBand.moving,
      ),
      teaser: InsightTeaser(
        generatorVersion: 'mvp_v1',
        headline: 'Headline',
        tensionLine: 'Tension',
        potentialLine: 'Potential',
        lockedHook: 'Locked',
        lockedItems: const [
          LockedTeaserItem(
            id: 'core_dynamic',
            title: 'What is really driving this',
            previewText: 'Preview one',
            premiumTargetKey: 'core_dynamic',
          ),
          LockedTeaserItem(
            id: 'timing',
            title: 'What the next step depends on',
            previewText: 'Preview two',
            premiumTargetKey: 'timing_outlook',
          ),
        ],
      ),
      premiumUnlocked: true,
      premiumReport: PremiumInsightReport(
        generatorVersion: 'mvp_v1',
        coreDynamic: PremiumInsightSection(title: 'Core', body: 'Core body'),
        attractionGlue: PremiumInsightSection(
          title: 'Attraction',
          body: 'Attraction body',
        ),
        friction: PremiumInsightSection(
          title: 'Friction',
          body: 'Friction body',
        ),
        hiddenImbalance: PremiumInsightSection(
          title: 'Imbalance',
          body: 'Imbalance body',
        ),
        timingOutlook: PremiumInsightSection(
          title: 'Timing',
          body: 'Timing body',
        ),
        guidance: PremiumInsightSection(
          title: 'Guidance',
          body: 'Guidance body',
        ),
        redGreenSummary: PremiumInsightSection(
          title: 'Summary',
          body: 'Summary body',
        ),
      ),
      generatorVersion: 'mvp_v1',
    );

    final json = original.toJson();
    final rebuilt = SavedScan.fromJson(json);

    expect(rebuilt.id, original.id);
    expect(rebuilt.timestampIso8601, original.timestampIso8601);
    expect(rebuilt.localeCode, original.localeCode);
    expect(rebuilt.input.toJson(), original.input.toJson());
    expect(rebuilt.signalProfile, original.signalProfile);
    expect(rebuilt.signalProfile.toJson(), original.signalProfile.toJson());
    expect(rebuilt.teaser, original.teaser);
    expect(rebuilt.premiumUnlocked, original.premiumUnlocked);
    expect(rebuilt.premiumReport, original.premiumReport);
    expect(rebuilt.generatorVersion, original.generatorVersion);
    expect(rebuilt.toJson(), json);
  });

  test(
    'saved scan round-trips with only required fields and preserves nulls',
    () {
      const original = SavedScan(
        id: 'scan_minimal',
        timestampIso8601: '2026-04-01T08:15:30.000Z',
        localeCode: 'en',
        input: ScanInput(personAName: 'Anna', personBName: 'Ben'),
        signalProfile: SignalProfile(
          seed: 12,
          generatorVersion: 'mvp_v1',
          attraction: 10,
          emotionalAlignment: 20,
          tension: 30,
          trustFriction: 40,
          futurePull: 50,
          imbalance: 60,
        ),
        teaser: InsightTeaser(
          generatorVersion: 'mvp_v1',
          headline: 'Headline',
          tensionLine: 'Tension',
          potentialLine: 'Potential',
          lockedHook: 'Locked',
          lockedItems: [],
        ),
        premiumUnlocked: false,
        generatorVersion: 'mvp_v1',
      );

      final rebuilt = SavedScan.fromJson(original.toJson());

      expect(rebuilt.id, original.id);
      expect(rebuilt.timestampIso8601, original.timestampIso8601);
      expect(rebuilt.localeCode, original.localeCode);
      expect(rebuilt.input.toJson(), original.input.toJson());
      expect(rebuilt.signalProfile, original.signalProfile);
      expect(rebuilt.teaser, original.teaser);
      expect(rebuilt.premiumUnlocked, isFalse);
      expect(rebuilt.premiumReport, isNull);
      expect(rebuilt.generatorVersion, original.generatorVersion);
      expect(rebuilt.toJson(), original.toJson());
    },
  );
}
