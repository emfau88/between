import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import '../text/app_language.dart';
import '../text/deterministic_template_library.dart';
import '../text/safe_interpretation.dart';
import '../text/sub_pattern_detector.dart';

class TimingOutlookGenerator {
  const TimingOutlookGenerator({
    SubPatternDetector detector = const SubPatternDetector(),
  }) : _detector = detector;

  final SubPatternDetector _detector;

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.timing(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );

    return PremiumInsightSection(
      title: language.pick(
        de: 'Timing und Ausblick',
        en: 'Timing and outlook',
        fa: 'زمان‌بندی و چشم‌انداز',
      ),
      body: finalizeTemplate(
        templates[bandVariantIndex(profile.futurePullBand, templates.length)],
        input,
        language,
      ),
    );
  }
}
