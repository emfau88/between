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
    final templates = DeterministicTemplateLibrary.guidance(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );
    final contradiction = _contradictionGenerator.generate(
      input: input,
      profile: profile,
      language: language,
    );
    final guidanceText = finalizeTemplate(
      templates[bandVariantIndex(profile.tensionBand, templates.length)],
      input,
      language,
    );

    return PremiumInsightSection(
      title: language.pick(
        de: 'Orientierung',
        en: 'Guidance',
        fa: 'راهنمایی',
      ),
      body: '$contradiction $guidanceText',
    );
  }

  PremiumInsightSection generateRedGreenSummary({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.summary(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );

    return PremiumInsightSection(
      title: language.pick(
        de: 'Kernaussage',
        en: 'Bottom line',
        fa: 'جمع‌بندی',
      ),
      body: finalizeTemplate(
        templates[bandVariantIndex(profile.futurePullBand, templates.length)],
        input,
        language,
      ),
    );
  }
}
