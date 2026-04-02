import '../../scanner/domain/scan_input.dart';
import 'generator_version.dart';
import 'premium_insight_report.dart';
import 'premium_sections/attraction_glue_generator.dart';
import 'premium_sections/core_dynamic_generator.dart';
import 'premium_sections/friction_generator.dart';
import 'premium_sections/guidance_summary_generator.dart';
import 'premium_sections/hidden_imbalance_generator.dart';
import 'premium_sections/timing_outlook_generator.dart';
import 'signal_profile.dart';
import 'text/app_language.dart';

class PremiumInsightReportAssembler {
  const PremiumInsightReportAssembler({
    required CoreDynamicGenerator coreDynamicGenerator,
    required AttractionGlueGenerator attractionGlueGenerator,
    required FrictionGenerator frictionGenerator,
    required HiddenImbalanceGenerator hiddenImbalanceGenerator,
    required TimingOutlookGenerator timingOutlookGenerator,
    required GuidanceSummaryGenerator guidanceSummaryGenerator,
  }) : _coreDynamicGenerator = coreDynamicGenerator,
       _attractionGlueGenerator = attractionGlueGenerator,
       _frictionGenerator = frictionGenerator,
       _hiddenImbalanceGenerator = hiddenImbalanceGenerator,
       _timingOutlookGenerator = timingOutlookGenerator,
       _guidanceSummaryGenerator = guidanceSummaryGenerator;

  final CoreDynamicGenerator _coreDynamicGenerator;
  final AttractionGlueGenerator _attractionGlueGenerator;
  final FrictionGenerator _frictionGenerator;
  final HiddenImbalanceGenerator _hiddenImbalanceGenerator;
  final TimingOutlookGenerator _timingOutlookGenerator;
  final GuidanceSummaryGenerator _guidanceSummaryGenerator;

  PremiumInsightReport assemble({
    required ScanInput input,
    required SignalProfile profile,
    required String languageCode,
  }) {
    final language = appLanguageFromCode(languageCode);

    return PremiumInsightReport(
      generatorVersion: insightGeneratorVersion,
      coreDynamic: _coreDynamicGenerator.generate(
        input: input,
        profile: profile,
        language: language,
      ),
      attractionGlue: _attractionGlueGenerator.generate(
        input: input,
        profile: profile,
        language: language,
      ),
      friction: _frictionGenerator.generate(
        input: input,
        profile: profile,
        language: language,
      ),
      hiddenImbalance: _hiddenImbalanceGenerator.generate(
        input: input,
        profile: profile,
        language: language,
      ),
      timingOutlook: _timingOutlookGenerator.generate(
        input: input,
        profile: profile,
        language: language,
      ),
      guidance: _guidanceSummaryGenerator.generateGuidance(
        input: input,
        profile: profile,
        language: language,
      ),
      redGreenSummary: _guidanceSummaryGenerator.generateRedGreenSummary(
        input: input,
        profile: profile,
        language: language,
      ),
    );
  }
}
