import 'dart:ui';

import '../../scanner/domain/crush_signal_enums.dart';
import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import '../../scanner/domain/situationship_enums.dart';
import '../../scanner/domain/talking_stage_enums.dart';
import 'crush_profile_bands.dart';
import 'current_scan_draft.dart';
import 'generator_version.dart';
import 'insight_teaser_assembler.dart';
import 'signal_profile.dart';
import 'signal_profile_generator.dart';
import 'situationship_profile_bands.dart';
import 'talking_stage_profile_bands.dart';

class CurrentScanDraftFactory {
  const CurrentScanDraftFactory({
    required SignalProfileGenerator signalProfileGenerator,
    required InsightTeaserAssembler insightTeaserAssembler,
  }) : _signalProfileGenerator = signalProfileGenerator,
       _insightTeaserAssembler = insightTeaserAssembler;

  final SignalProfileGenerator _signalProfileGenerator;
  final InsightTeaserAssembler _insightTeaserAssembler;

  CurrentScanDraft create({required ScanInput input, required Locale locale}) {
    final signalProfile = _applySituationshipSignals(
      _applyTalkingStageSignals(
        _applyCrushSignals(_signalProfileGenerator.generate(input), input),
        input,
      ),
      input,
    );
    final insightTeaser = _insightTeaserAssembler.assemble(
      locale: locale,
      input: input,
      profile: signalProfile,
    );

    return CurrentScanDraft(
      input: input,
      signalProfile: signalProfile,
      insightTeaser: insightTeaser,
      generatorVersion: insightGeneratorVersion,
    );
  }

  SignalProfile _applyCrushSignals(SignalProfile base, ScanInput input) {
    if (input.relationshipType != RelationshipType.crush) {
      return base.copyWith(
        clearVisibilityBand: true,
        clearSignalBand: true,
        clearBlockadeBand: true,
        clearDirectionBand: true,
      );
    }

    final visibility = switch (input.contactFrequency) {
      ContactFrequency.none => VisibilityBand.low,
      ContactFrequency.occasional => VisibilityBand.mid,
      ContactFrequency.regular => VisibilityBand.high,
      null => null,
    };

    final signalBand = _signalBandFor(
      personReaction: input.personReaction,
      signalClarity: input.signalClarity,
    );

    final blockadeBand = switch (input.blockadeType) {
      BlockadeType.barelyKnow => BlockadeBand.distance,
      BlockadeType.unclearStanding => BlockadeBand.unclear,
      BlockadeType.selfHesitation => BlockadeBand.self,
      null => null,
    };

    final directionBand = switch (input.situationDirection) {
      SituationDirection.notMoving => DirectionBand.still,
      SituationDirection.hardToRead => DirectionBand.unreadable,
      SituationDirection.slowlyMoving => DirectionBand.moving,
      null => null,
    };

    return base.copyWith(
      visibilityBand: visibility,
      signalBand: signalBand,
      blockadeBand: blockadeBand,
      directionBand: directionBand,
      clearVisibilityBand: visibility == null,
      clearSignalBand: signalBand == null,
      clearBlockadeBand: blockadeBand == null,
      clearDirectionBand: directionBand == null,
    );
  }

  SignalStrengthBand? _signalBandFor({
    required PersonReaction? personReaction,
    required SignalClarity? signalClarity,
  }) {
    if (personReaction == null || signalClarity == null) {
      return null;
    }

    final reactionLevel = switch (personReaction) {
      PersonReaction.noReaction => 0,
      PersonReaction.friendlyNeutral => 1,
      PersonReaction.noticeablyDifferent => 2,
    };
    final clarityLevel = switch (signalClarity) {
      SignalClarity.nothing => 0,
      SignalClarity.ambiguous => 1,
      SignalClarity.clearlyPositive => 2,
    };

    if (reactionLevel == 2 && clarityLevel == 2) {
      return SignalStrengthBand.high;
    }

    if (reactionLevel == 0 && clarityLevel == 0) {
      return SignalStrengthBand.low;
    }

    return SignalStrengthBand.mid;
  }

  SignalProfile _applyTalkingStageSignals(SignalProfile base, ScanInput input) {
    if (input.relationshipType != RelationshipType.talkingStage) {
      return base.copyWith(
        clearInitiativeBand: true,
        clearInterestBand: true,
        clearConsistencyBand: true,
        clearTalkingStageBlockadeBand: true,
        clearTalkingStageDirectionBand: true,
      );
    }

    final initiativeBand = switch (input.contactInitiative) {
      ContactInitiative.mostlyMe => InitiativeBand.me,
      ContactInitiative.roughlyEqual => InitiativeBand.equal,
      ContactInitiative.mostlyThem => InitiativeBand.them,
      null => null,
    };

    final interestBand = switch (input.interestQuality) {
      InterestQuality.reserved => InterestBand.low,
      InterestQuality.hardToRead => InterestBand.unclear,
      InterestQuality.feelsGenuine => InterestBand.genuine,
      null => null,
    };

    final consistencyBand = switch (input.contactConsistency) {
      ContactConsistency.keepsBreaking => ConsistencyBand.breaking,
      ContactConsistency.comesInWaves => ConsistencyBand.waves,
      ContactConsistency.stable => ConsistencyBand.stable,
      null => null,
    };

    final blockadeBand = switch (input.talkingStageBlockade) {
      TalkingStageBlockade.tooLittleKnowledge =>
        TalkingStageBlockadeBand.tooEarly,
      TalkingStageBlockade.oneKeepsDistance =>
        TalkingStageBlockadeBand.distanced,
      TalkingStageBlockade.unclearIfMutual => TalkingStageBlockadeBand.unclear,
      null => null,
    };

    final directionBand = switch (input.talkingStageDirection) {
      TalkingStageDirection.stagnating => TalkingStageDirectionBand.still,
      TalkingStageDirection.hardToRead => TalkingStageDirectionBand.unreadable,
      TalkingStageDirection.movingForward => TalkingStageDirectionBand.moving,
      null => null,
    };

    return base.copyWith(
      initiativeBand: initiativeBand,
      interestBand: interestBand,
      consistencyBand: consistencyBand,
      talkingStageBlockadeBand: blockadeBand,
      talkingStageDirectionBand: directionBand,
      clearInitiativeBand: initiativeBand == null,
      clearInterestBand: interestBand == null,
      clearConsistencyBand: consistencyBand == null,
      clearTalkingStageBlockadeBand: blockadeBand == null,
      clearTalkingStageDirectionBand: directionBand == null,
    );
  }

  SignalProfile _applySituationshipSignals(
    SignalProfile base,
    ScanInput input,
  ) {
    if (input.relationshipType != RelationshipType.situationship) {
      return base.copyWith(
        clearClarityBand: true,
        clearAvoidanceBand: true,
        clearBalanceBand: true,
        clearStayBand: true,
        clearSituationshipDirectionBand: true,
      );
    }

    final clarityBand = switch (input.situationshipClarity) {
      SituationshipClarity.neverSpoken => ClarityBand.none,
      SituationshipClarity.hintedNotNamed => ClarityBand.hinted,
      SituationshipClarity.bothKnow => ClarityBand.known,
      null => null,
    };

    final avoidanceBand = switch (input.commitmentAvoidance) {
      CommitmentAvoidance.themMore => AvoidanceBand.them,
      CommitmentAvoidance.bothAvoiding => AvoidanceBand.both,
      CommitmentAvoidance.meMore => AvoidanceBand.me,
      null => null,
    };

    final balanceBand = switch (input.emotionalBalance) {
      EmotionalBalance.iInvestMore => BalanceBand.meMore,
      EmotionalBalance.roughlyEqual => BalanceBand.equal,
      EmotionalBalance.theyInvestMore => BalanceBand.themMore,
      null => null,
    };

    final stayBand = switch (input.stayReason) {
      StayReason.connectionFeelsReal => StayBand.connection,
      StayReason.fearOfLosingIt => StayBand.fear,
      StayReason.hopingItSelfResolves => StayBand.hope,
      null => null,
    };

    final directionBand = switch (input.situationshipDirection) {
      SituationshipDirection.goingInCircles =>
        SituationshipDirectionBand.circles,
      SituationshipDirection.hardToGrasp => SituationshipDirectionBand.unclear,
      SituationshipDirection.slowlyMoving => SituationshipDirectionBand.moving,
      null => null,
    };

    return base.copyWith(
      clarityBand: clarityBand,
      avoidanceBand: avoidanceBand,
      balanceBand: balanceBand,
      stayBand: stayBand,
      situationshipDirectionBand: directionBand,
      clearClarityBand: clarityBand == null,
      clearAvoidanceBand: avoidanceBand == null,
      clearBalanceBand: balanceBand == null,
      clearStayBand: stayBand == null,
      clearSituationshipDirectionBand: directionBand == null,
    );
  }
}
