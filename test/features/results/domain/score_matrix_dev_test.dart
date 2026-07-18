// Entwickler-Werkzeug: druckt die Score-Matrix für repräsentative
// Antwort-Kombinationen. Mit `flutter test -r expanded` laufen lassen,
// um die Plausibilität der Gewichte zu prüfen. Assertet nur den Wertebereich.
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

  final namePairs = [('Anna', 'Ben'), ('Charlotte', 'Sebastian')];

  final scenarios = <String, ScanInput>{
    'crush negativ': const ScanInput(
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.none,
      personReaction: PersonReaction.noReaction,
      signalClarity: SignalClarity.nothing,
      blockadeType: BlockadeType.barelyKnow,
      situationDirection: SituationDirection.notMoving,
    ),
    'crush mittel': const ScanInput(
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.occasional,
      personReaction: PersonReaction.friendlyNeutral,
      signalClarity: SignalClarity.ambiguous,
      blockadeType: BlockadeType.unclearStanding,
      situationDirection: SituationDirection.hardToRead,
    ),
    'crush positiv': const ScanInput(
      relationshipType: RelationshipType.crush,
      contactFrequency: ContactFrequency.regular,
      personReaction: PersonReaction.noticeablyDifferent,
      signalClarity: SignalClarity.clearlyPositive,
      blockadeType: BlockadeType.selfHesitation,
      situationDirection: SituationDirection.slowlyMoving,
    ),
    'talking negativ': const ScanInput(
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.mostlyMe,
      interestQuality: InterestQuality.reserved,
      contactConsistency: ContactConsistency.keepsBreaking,
      talkingStageBlockade: TalkingStageBlockade.oneKeepsDistance,
      talkingStageDirection: TalkingStageDirection.stagnating,
    ),
    'talking positiv': const ScanInput(
      relationshipType: RelationshipType.talkingStage,
      contactInitiative: ContactInitiative.roughlyEqual,
      interestQuality: InterestQuality.feelsGenuine,
      contactConsistency: ContactConsistency.stable,
      talkingStageBlockade: TalkingStageBlockade.tooLittleKnowledge,
      talkingStageDirection: TalkingStageDirection.movingForward,
    ),
    'situationship einseitig': const ScanInput(
      relationshipType: RelationshipType.situationship,
      situationshipClarity: SituationshipClarity.neverSpoken,
      commitmentAvoidance: CommitmentAvoidance.themMore,
      emotionalBalance: EmotionalBalance.iInvestMore,
      stayReason: StayReason.fearOfLosingIt,
      situationshipDirection: SituationshipDirection.goingInCircles,
    ),
    'situationship stabil': const ScanInput(
      relationshipType: RelationshipType.situationship,
      situationshipClarity: SituationshipClarity.bothKnow,
      commitmentAvoidance: CommitmentAvoidance.meMore,
      emotionalBalance: EmotionalBalance.roughlyEqual,
      stayReason: StayReason.connectionFeelsReal,
      situationshipDirection: SituationshipDirection.slowlyMoving,
    ),
    'breakup sehnsucht': const ScanInput(
      relationshipType: RelationshipType.breakupEx,
      breakupInitiative: BreakupInitiative.theyEndedIt,
      breakupContact: BreakupContact.regular,
      breakupUnresolved: BreakupUnresolved.feelingsStillThere,
      breakupEmotionalStand: BreakupEmotionalStand.wantItBack,
      breakupDirection: BreakupDirection.pullingMeBack,
    ),
    'breakup abschluss': const ScanInput(
      relationshipType: RelationshipType.breakupEx,
      breakupInitiative: BreakupInitiative.mutual,
      breakupContact: BreakupContact.none,
      breakupUnresolved: BreakupUnresolved.nothingReally,
      breakupEmotionalStand: BreakupEmotionalStand.movingOn,
      breakupDirection: BreakupDirection.becomingClearer,
    ),
    'beziehung eskaliert': const ScanInput(
      relationshipType: RelationshipType.relationship,
      relationshipChange: RelationshipChange.concreteTensions,
      conflictStyle: ConflictStyle.escalatesOrLingers,
      emotionalCloseness: EmotionalCloseness.clearlyDistant,
      relationshipDoubt: RelationshipDoubt.oneHasChanged,
      relationshipDirection: RelationshipDirection.slowlyDrifting,
    ),
    'beziehung stabil': const ScanInput(
      relationshipType: RelationshipType.relationship,
      relationshipChange: RelationshipChange.stable,
      conflictStyle: ConflictStyle.weAddressIt,
      emotionalCloseness: EmotionalCloseness.closeAndConnected,
      relationshipDoubt: RelationshipDoubt.sameDirection,
      relationshipDirection: RelationshipDirection.workingOnIt,
    ),
    'ohne antworten': const ScanInput(
      relationshipType: RelationshipType.crush,
    ),
  };

  test('score matrix stays within 10..92 (printout for tuning)', () {
    final buffer = StringBuffer()
      ..writeln('')
      ..writeln(
        '${'Szenario'.padRight(26)}${'Namen'.padRight(12)}'
        'ATT  ALI  TEN  FRI  FUT  IMB',
      );

    for (final entry in scenarios.entries) {
      for (final (nameA, nameB) in namePairs) {
        final profile = generator.generate(
          entry.value.copyWith(personAName: nameA, personBName: nameB),
        );
        buffer.writeln(
          '${entry.key.padRight(26)}${'$nameA/$nameB'.padRight(12)}'
          '${_row(profile)}',
        );
        for (final score in _scores(profile)) {
          expect(score, inInclusiveRange(10, 92), reason: entry.key);
        }
      }
    }

    // ignore: avoid_print
    print(buffer);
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

String _row(SignalProfile profile) {
  return _scores(profile)
      .map((score) => score.toString().padLeft(3).padRight(5))
      .join('');
}
