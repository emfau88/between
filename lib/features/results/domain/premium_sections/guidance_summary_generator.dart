import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import '../text/app_language.dart';
import '../text/deterministic_template_library.dart';
import '../text/safe_interpretation.dart';
import '../text/sub_pattern_detector.dart';
import 'contradiction_generator.dart';

class GuidanceSummaryGenerator {
  const GuidanceSummaryGenerator({
    ContradictionGenerator contradictionGenerator =
        const ContradictionGenerator(),
    SubPatternDetector detector = const SubPatternDetector(),
  }) : _contradictionGenerator = contradictionGenerator,
       _detector = detector;

  final ContradictionGenerator _contradictionGenerator;
  final SubPatternDetector _detector;

  PremiumInsightSection generateGuidance({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.guidanceTemplates[pattern]![language]!;
    final variant = profile.tensionBand.index >= SignalScoreBand.active.index ? 0 : 1;
    final contradiction = _contradictionGenerator.generate(
      input: input,
      profile: profile,
      language: language,
    );
    final guidance = softenStatement(
      templates[variant.clamp(0, templates.length - 1)],
      language,
    );

    return PremiumInsightSection(
      title: language == AppLanguage.de ? 'Orientierung' : 'Guidance',
      body: '$contradiction $guidance',
    );
  }

  PremiumInsightSection generateRedGreenSummary({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.summaryTemplates[pattern]![language]!;
    final variant = profile.futurePullBand.index >= SignalScoreBand.active.index ? 0 : 1;

    return PremiumInsightSection(
      title: language == AppLanguage.de ? 'Kernaussage' : 'Bottom line',
      body: softenStatement(templates[variant.clamp(0, templates.length - 1)], language),
    );
  }
}
