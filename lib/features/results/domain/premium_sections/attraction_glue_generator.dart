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
    final templates = DeterministicTemplateLibrary.attraction(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );
    // Beide Dimensionen müssen tragen: das schwächere Band bestimmt die Stufe.
    final band = profile.attractionBand.index <= profile.futurePullBand.index
        ? profile.attractionBand
        : profile.futurePullBand;

    return PremiumInsightSection(
      title: language.pick(
        de: 'Was euch zusammenzieht',
        en: 'What pulls you together',
        fa: 'آنچه شما را به هم نزدیک می‌کند',
      ),
      body: finalizeTemplate(
        templates[bandVariantIndex(band, templates.length)],
        input,
        language,
      ),
    );
  }
}
