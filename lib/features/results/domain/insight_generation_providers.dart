import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/seed/seed_builder.dart';
import '../../scanner/domain/scan_seed_deriver.dart';
import 'current_scan_draft_factory.dart';
import 'insight_teaser_assembler.dart';
import 'signal_profile_generator.dart';
import 'signal_profile_guardrails.dart';
import 'teaser_line_generators.dart';

final seedBuilderProvider = Provider<SeedBuilder>((ref) {
  return const SeedBuilder();
});

final scanSeedDeriverProvider = Provider<ScanSeedDeriver>((ref) {
  return ScanSeedDeriver(ref.read(seedBuilderProvider));
});

final signalProfileGuardrailsProvider = Provider<SignalProfileGuardrails>((
  ref,
) {
  return const SignalProfileGuardrails();
});

final signalProfileGeneratorProvider = Provider<SignalProfileGenerator>((ref) {
  return SignalProfileGenerator(
    seedDeriver: ref.read(scanSeedDeriverProvider),
    guardrails: ref.read(signalProfileGuardrailsProvider),
  );
});

final teaserLineGeneratorsProvider = Provider<TeaserLineGenerators>((ref) {
  return const TeaserLineGenerators();
});

final insightTeaserAssemblerProvider = Provider<InsightTeaserAssembler>((ref) {
  return InsightTeaserAssembler(ref.read(teaserLineGeneratorsProvider));
});

final currentScanDraftFactoryProvider = Provider<CurrentScanDraftFactory>((
  ref,
) {
  return CurrentScanDraftFactory(
    signalProfileGenerator: ref.read(signalProfileGeneratorProvider),
    insightTeaserAssembler: ref.read(insightTeaserAssemblerProvider),
  );
});
