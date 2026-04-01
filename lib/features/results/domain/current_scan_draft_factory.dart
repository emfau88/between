import 'dart:ui';

import '../../scanner/domain/scan_input.dart';
import 'current_scan_draft.dart';
import 'generator_version.dart';
import 'insight_teaser_assembler.dart';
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
    final signalProfile = _signalProfileGenerator.generate(input);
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
}
