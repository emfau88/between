import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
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

  const positiveCrush = ScanInput(
    personAName: 'Anna',
    personBName: 'Mila',
    relationshipType: RelationshipType.crush,
    contactFrequency: ContactFrequency.regular,
    personReaction: PersonReaction.noticeablyDifferent,
    signalClarity: SignalClarity.clearlyPositive,
    blockadeType: BlockadeType.selfHesitation,
    situationDirection: SituationDirection.slowlyMoving,
  );
  const negativeCrush = ScanInput(
    personAName: 'Anna',
    personBName: 'Mila',
    relationshipType: RelationshipType.crush,
    contactFrequency: ContactFrequency.none,
    personReaction: PersonReaction.noReaction,
    signalClarity: SignalClarity.nothing,
    blockadeType: BlockadeType.barelyKnow,
    situationDirection: SituationDirection.notMoving,
  );

  test('answers dominate: extreme answer sets move scores strongly', () {
    final positive = generator.generate(positiveCrush);
    final negative = generator.generate(negativeCrush);

    expect(positive.attraction - negative.attraction, greaterThanOrEqualTo(25));
    expect(positive.futurePull - negative.futurePull, greaterThanOrEqualTo(25));
  });

  test('name noise is small: same answers, different names', () {
    final base = generator.generate(positiveCrush);
    final renamed = generator.generate(
      positiveCrush.copyWith(
        personAName: 'Charlotte',
        personBName: 'Sebastian',
      ),
    );

    for (final delta in _deltas(base, renamed)) {
      expect(delta, lessThanOrEqualTo(12));
    }
  });

  test('null answers degrade to mid-band scores', () {
    const bare = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.crush,
    );
    const untyped = ScanInput(personAName: 'Anna', personBName: 'Ben');

    for (final profile in [
      generator.generate(bare),
      generator.generate(untyped),
    ]) {
      for (final score in _scores(profile)) {
        expect(score, inInclusiveRange(30, 68));
      }
    }
  });

  test('crush with clearly positive signals scores high attraction', () {
    final profile = generator.generate(positiveCrush);
    expect(profile.attraction, greaterThanOrEqualTo(70));
  });

  test('escalating relationship conflict scores high tension and friction', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.relationship,
      relationshipChange: RelationshipChange.concreteTensions,
      conflictStyle: ConflictStyle.escalatesOrLingers,
      emotionalCloseness: EmotionalCloseness.clearlyDistant,
      relationshipDoubt: RelationshipDoubt.oneHasChanged,
      relationshipDirection: RelationshipDirection.slowlyDrifting,
    );

    final profile = generator.generate(input);

    expect(profile.tension, greaterThanOrEqualTo(70));
    expect(profile.trustFriction, greaterThanOrEqualTo(65));
  });

  test('one-sided situationship scores high imbalance', () {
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

    final profile = generator.generate(input);

    expect(profile.imbalance, greaterThanOrEqualTo(65));
  });

  test('breakup longing pulls futurePull far above moving-on', () {
    const longing = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.breakupEx,
      breakupInitiative: BreakupInitiative.theyEndedIt,
      breakupContact: BreakupContact.regular,
      breakupUnresolved: BreakupUnresolved.feelingsStillThere,
      breakupEmotionalStand: BreakupEmotionalStand.wantItBack,
      breakupDirection: BreakupDirection.pullingMeBack,
    );
    const movingOn = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.breakupEx,
      breakupInitiative: BreakupInitiative.mutual,
      breakupContact: BreakupContact.none,
      breakupUnresolved: BreakupUnresolved.nothingReally,
      breakupEmotionalStand: BreakupEmotionalStand.movingOn,
      breakupDirection: BreakupDirection.becomingClearer,
    );

    final longingProfile = generator.generate(longing);
    final movingOnProfile = generator.generate(movingOn);

    expect(
      longingProfile.futurePull - movingOnProfile.futurePull,
      greaterThanOrEqualTo(20),
    );
  });

  test('genuine talking stage scores high futurePull', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.roughlyEqual,
      interestQuality: InterestQuality.feelsGenuine,
      contactConsistency: ContactConsistency.stable,
      talkingStageBlockade: TalkingStageBlockade.tooLittleKnowledge,
      talkingStageDirection: TalkingStageDirection.movingForward,
    );

    final profile = generator.generate(input);

    expect(profile.futurePull, greaterThanOrEqualTo(65));
  });

  test('dating uses the talking-stage weights', () {
    const talking = ScanInput(
      personAName: 'Anna',
      personBName: 'Mila',
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.mostlyMe,
      interestQuality: InterestQuality.reserved,
      contactConsistency: ContactConsistency.keepsBreaking,
      talkingStageBlockade: TalkingStageBlockade.oneKeepsDistance,
      talkingStageDirection: TalkingStageDirection.stagnating,
    );
    final dating = talking.copyWith(relationshipType: RelationshipType.dating);

    final talkingProfile = generator.generate(talking);
    final datingProfile = generator.generate(dating);

    // Gleiche Antworten, gleiche Gewichte — Unterschied nur Seed-Rauschen
    // (relationshipType ist Teil des Seeds).
    for (final delta in _deltas(talkingProfile, datingProfile)) {
      expect(delta, lessThanOrEqualTo(12));
    }
  });
}

List<int> _scores(SignalProfile profile) {
  return [
    profile.attraction,
    profile.emotionalAlignment,
    profile.tension,
    profile.trustFriction,
    profile.futurePull,
    profile.imbalance,
  ];
}

List<int> _deltas(SignalProfile a, SignalProfile b) {
  final scoresA = _scores(a);
  final scoresB = _scores(b);
  return [
    for (var i = 0; i < scoresA.length; i++) (scoresA[i] - scoresB[i]).abs(),
  ];
}
