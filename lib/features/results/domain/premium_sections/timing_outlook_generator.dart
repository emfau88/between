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
    final templates = DeterministicTemplateLibrary.timingTemplates[pattern]![language]!;
    final variant = profile.futurePullBand.index >= SignalScoreBand.active.index ? 0 : 1;

    return PremiumInsightSection(
      title: language == AppLanguage.de ? 'Timing und Ausblick' : 'Timing and outlook',
      body: softenStatement(templates[variant.clamp(0, templates.length - 1)], language),
    );
  }
}
