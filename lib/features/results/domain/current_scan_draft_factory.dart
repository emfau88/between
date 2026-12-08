import 'dart:ui';

import '../../scanner/domain/breakup_enums.dart';
import '../../scanner/domain/crush_signal_enums.dart';
import '../../scanner/domain/relationship_enums.dart';
import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import '../../scanner/domain/situationship_enums.dart';
import '../../scanner/domain/talking_stage_enums.dart';
import 'breakup_profile_bands.dart';
import 'crush_profile_bands.dart';
import 'current_scan_draft.dart';
import 'generator_version.dart';
import 'insight_teaser_assembler.dart';
import 'premium_sections/core_dynamic_generator.dart';
import 'relationship_profile_bands.dart';
import 'signal_profile.dart';
import 'signal_profile_generator.dart';
import 'situationship_profile_bands.dart';
import 'talking_stage_profile_bands.dart';
import 'text/app_language.dart';

class CurrentScanDraftFactory {
  const CurrentScanDraftFactory({
    required SignalProfileGenerator signalProfileGenerator,
    required InsightTeaserAssembler insightTeaserAssembler,
    required CoreDynamicGenerator coreDynamicGenerator,
  }) : _signalProfileGenerator = signalProfileGenerator,
       _insightTeaserAssembler = insightTeaserAssembler,
       _coreDynamicGenerator = coreDynamicGenerator;

  final SignalProfileGenerator _signalProfileGenerator;
  final InsightTeaserAssembler _insightTeaserAssembler;
  final CoreDynamicGenerator _coreDynamicGenerator;

  CurrentScanDraft create({required ScanInput input, required Locale locale}) {
    final signalProfile = _applyRelationshipSignals(
      _applyBreakupSignals(
        _applySituationshipSignals(
          _applyTalkingStageSignals(
            _applyCrushSignals(_signalProfileGenerator.generate(input), input),
            input,
          ),
          input,
        ),
        input,
      ),
      input,
    );
    final insightTeaser = _insightTeaserAssembler.assemble(
      locale: locale,
      input: input,
      profile: signalProfile,
    );
    final language = appLanguageFromLocale(locale);
    final coreDynamic = _coreDynamicGenerator.generate(
      input: input,
      profile: signalProfile,
      language: language,
    );

    return CurrentScanDraft(
      input: input,
      signalProfile: signalProfile,
      insightTeaser: insightTeaser,
      generatorVersion: insightGeneratorVersion,
      coreDynamic: coreDynamic,
      savedScanId:
          '${signalProfile.seed}-${DateTime.now().toUtc().millisecondsSinceEpoch}',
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
    if (input.relationshipType != RelationshipType.talkingStage &&
        input.relationshipType != RelationshipType.dating) {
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

  SignalProfile _applyBreakupSignals(SignalProfile base, ScanInput input) {
    if (input.relationshipType != RelationshipType.breakupEx) {
      return base.copyWith(
        clearBreakupInitiativeBand: true,
        clearBreakupContactBand: true,
        clearBreakupUnresolvedBand: true,
        clearBreakupEmotionalBand: true,
        clearBreakupDirectionBand: true,
      );
    }

    final initiativeBand = switch (input.breakupInitiative) {
      BreakupInitiative.iEndedIt => BreakupInitiativeBand.me,
      BreakupInitiative.mutual => BreakupInitiativeBand.mutual,
      BreakupInitiative.theyEndedIt => BreakupInitiativeBand.them,
      null => null,
    };

    final contactBand = switch (input.breakupContact) {
      BreakupContact.none => BreakupContactBand.none,
      BreakupContact.sporadic => BreakupContactBand.sporadic,
      BreakupContact.regular => BreakupContactBand.regular,
      null => null,
    };

    final unresolvedBand = switch (input.breakupUnresolved) {
      BreakupUnresolved.nothingReally => BreakupUnresolvedBand.closed,
      BreakupUnresolved.feelingsStillThere => BreakupUnresolvedBand.feelings,
      BreakupUnresolved.concreteConflict => BreakupUnresolvedBand.conflict,
      null => null,
    };

    final emotionalBand = switch (input.breakupEmotionalStand) {
      BreakupEmotionalStand.movingOn => BreakupEmotionalBand.moving,
      BreakupEmotionalStand.backAndForth => BreakupEmotionalBand.torn,
      BreakupEmotionalStand.wantItBack => BreakupEmotionalBand.wantBack,
      null => null,
    };

    final directionBand = switch (input.breakupDirection) {
      BreakupDirection.becomingClearer => BreakupDirectionBand.clearing,
      BreakupDirection.staysUnclear => BreakupDirectionBand.unclear,
      BreakupDirection.pullingMeBack => BreakupDirectionBand.pulling,
      null => null,
    };

    return base.copyWith(
      breakupInitiativeBand: initiativeBand,
      breakupContactBand: contactBand,
      breakupUnresolvedBand: unresolvedBand,
      breakupEmotionalBand: emotionalBand,
      breakupDirectionBand: directionBand,
      clearBreakupInitiativeBand: initiativeBand == null,
      clearBreakupContactBand: contactBand == null,
      clearBreakupUnresolvedBand: unresolvedBand == null,
      clearBreakupEmotionalBand: emotionalBand == null,
      clearBreakupDirectionBand: directionBand == null,
    );
  }

  SignalProfile _applyRelationshipSignals(SignalProfile base, ScanInput input) {
    if (input.relationshipType != RelationshipType.relationship) {
      return base.copyWith(
        clearStabilityBand: true,
        clearConflictBand: true,
        clearClosenessBand: true,
        clearDoubtBand: true,
        clearRelationshipDirectionBand: true,
      );
    }

    final stabilityBand = switch (input.relationshipChange) {
      RelationshipChange.stable => StabilityBand.stable,
      RelationshipChange.driftedApart => StabilityBand.drifted,
      RelationshipChange.concreteTensions => StabilityBand.tensions,
      null => null,
    };

    final conflictBand = switch (input.conflictStyle) {
      ConflictStyle.weAddressIt => ConflictBand.addressed,
      ConflictStyle.weAvoidIt => ConflictBand.avoided,
      ConflictStyle.escalatesOrLingers => ConflictBand.escalating,
      null => null,
    };

    final closenessBand = switch (input.emotionalCloseness) {
      EmotionalCloseness.closeAndConnected => ClosenessBand.close,
      EmotionalCloseness.fluctuating => ClosenessBand.fluctuating,
      EmotionalCloseness.clearlyDistant => ClosenessBand.distant,
      null => null,
    };

    final doubtBand = switch (input.relationshipDoubt) {
      RelationshipDoubt.sameDirection => DoubtBand.aligned,
      RelationshipDoubt.oneHasChanged => DoubtBand.changed,
      RelationshipDoubt.foundationHolding => DoubtBand.foundation,
      null => null,
    };

    final directionBand = switch (input.relationshipDirection) {
      RelationshipDirection.workingOnIt => RelationshipDirectionBand.working,
      RelationshipDirection.hardToRead => RelationshipDirectionBand.unclear,
      RelationshipDirection.slowlyDrifting =>
        RelationshipDirectionBand.drifting,
      null => null,
    };

    return base.copyWith(
      stabilityBand: stabilityBand,
      conflictBand: conflictBand,
      closenessBand: closenessBand,
      doubtBand: doubtBand,
      relationshipDirectionBand: directionBand,
      clearStabilityBand: stabilityBand == null,
      clearConflictBand: conflictBand == null,
      clearClosenessBand: closenessBand == null,
      clearDoubtBand: doubtBand == null,
      clearRelationshipDirectionBand: directionBand == null,
    );
  }
}
