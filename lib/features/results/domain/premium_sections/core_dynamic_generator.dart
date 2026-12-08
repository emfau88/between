import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import '../text/app_language.dart';
import '../text/deterministic_template_library.dart';
import '../text/safe_interpretation.dart';
import '../text/sub_pattern_detector.dart';

class CoreDynamicGenerator {
  const CoreDynamicGenerator({
    SubPatternDetector detector = const SubPatternDetector(),
  }) : _detector = detector;

  final SubPatternDetector _detector;

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.coreDynamic(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );

    return PremiumInsightSection(
      title: language.pick(
        de: 'Kerndynamik',
        en: 'Core dynamic',
        fa: 'پویایی اصلی',
      ),
      body: finalizeTemplate(
        templates[bandVariantIndex(profile.tensionBand, templates.length)],
        input,
        language,
      ),
    );
  }
}
