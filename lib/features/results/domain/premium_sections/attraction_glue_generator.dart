import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import '../text/app_language.dart';
import '../text/deterministic_template_library.dart';
import '../text/safe_interpretation.dart';
import '../text/sub_pattern_detector.dart';

class AttractionGlueGenerator {
  const AttractionGlueGenerator({
    SubPatternDetector detector = const SubPatternDetector(),
  }) : _detector = detector;

  final SubPatternDetector _detector;

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.attractionTemplates[pattern]![language]!;
    final variant =
        profile.attractionBand.index >= SignalScoreBand.active.index &&
            profile.futurePullBand.index >= SignalScoreBand.active.index
        ? 0
        : 1;

    return PremiumInsightSection(
      title: language == AppLanguage.de
          ? 'Was euch zusammenzieht'
          : 'What pulls you together',
      body: softenStatement(templates[variant.clamp(0, templates.length - 1)], language),
    );
  }
}
