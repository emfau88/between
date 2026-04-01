import 'dart:ui';

import '../../scanner/domain/crush_signal_enums.dart';
import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import 'crush_profile_bands.dart';
import 'current_scan_draft.dart';
import 'generator_version.dart';
import 'insight_teaser_assembler.dart';
import 'signal_profile.dart';
import 'signal_profile_generator.dart';

class CurrentScanDraftFactory {
  const CurrentScanDraftFactory({
    required SignalProfileGenerator signalProfileGenerator,
    required InsightTeaserAssembler insightTeaserAssembler,
  }) : _signalProfileGenerator = signalProfileGenerator,
       _insightTeaserAssembler = insightTeaserAssembler;

  final SignalProfileGenerator _signalProfileGenerator;
  final InsightTeaserAssembler _insightTeaserAssembler;

  CurrentScanDraft create({required ScanInput input, required Locale locale}) {
    final signalProfile = _applyCrushSignals(
      _signalProfileGenerator.generate(input),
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
}
