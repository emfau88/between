import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/seed/seed_builder.dart';
import '../../scanner/domain/scan_seed_deriver.dart';
import 'current_scan_draft_factory.dart';
import 'insight_teaser_assembler.dart';
import 'locked_teaser_items_generator.dart';
import 'premium_insight_report_assembler.dart';
import 'premium_sections/attraction_glue_generator.dart';
import 'premium_sections/core_dynamic_generator.dart';
import 'premium_sections/friction_generator.dart';
import 'premium_sections/guidance_summary_generator.dart';
import 'premium_sections/hidden_imbalance_generator.dart';
import 'premium_sections/timing_outlook_generator.dart';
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

final lockedTeaserItemsGeneratorProvider = Provider<LockedTeaserItemsGenerator>((
  ref,
) {
  return const LockedTeaserItemsGenerator();
});

final insightTeaserAssemblerProvider = Provider<InsightTeaserAssembler>((ref) {
  return InsightTeaserAssembler(
    ref.read(teaserLineGeneratorsProvider),
    ref.read(lockedTeaserItemsGeneratorProvider),
  );
});

final currentScanDraftFactoryProvider = Provider<CurrentScanDraftFactory>((
  ref,
) {
  return CurrentScanDraftFactory(
    signalProfileGenerator: ref.read(signalProfileGeneratorProvider),
    insightTeaserAssembler: ref.read(insightTeaserAssemblerProvider),
    coreDynamicGenerator: ref.read(coreDynamicGeneratorProvider),
  );
});

final coreDynamicGeneratorProvider = Provider<CoreDynamicGenerator>((ref) {
  return const CoreDynamicGenerator();
});

final attractionGlueGeneratorProvider = Provider<AttractionGlueGenerator>((
  ref,
) {
  return const AttractionGlueGenerator();
});

final frictionGeneratorProvider = Provider<FrictionGenerator>((ref) {
  return const FrictionGenerator();
});

final hiddenImbalanceGeneratorProvider = Provider<HiddenImbalanceGenerator>((
  ref,
) {
  return const HiddenImbalanceGenerator();
});

final timingOutlookGeneratorProvider = Provider<TimingOutlookGenerator>((ref) {
  return const TimingOutlookGenerator();
});

final guidanceSummaryGeneratorProvider = Provider<GuidanceSummaryGenerator>((
  ref,
) {
  return const GuidanceSummaryGenerator();
});

final premiumInsightReportAssemblerProvider =
    Provider<PremiumInsightReportAssembler>((ref) {
      return PremiumInsightReportAssembler(
        coreDynamicGenerator: ref.read(coreDynamicGeneratorProvider),
        attractionGlueGenerator: ref.read(attractionGlueGeneratorProvider),
        frictionGenerator: ref.read(frictionGeneratorProvider),
        hiddenImbalanceGenerator: ref.read(hiddenImbalanceGeneratorProvider),
        timingOutlookGenerator: ref.read(timingOutlookGeneratorProvider),
        guidanceSummaryGenerator: ref.read(guidanceSummaryGeneratorProvider),
      );
    });
