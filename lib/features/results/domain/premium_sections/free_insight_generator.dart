import '../../../scanner/domain/scan_input.dart';
import '../premium_insight_section.dart';
import '../signal_profile.dart';
import '../signal_score_band.dart';
import '../teaser_line_generators.dart';
import '../text/app_language.dart';
import '../text/deterministic_template_library.dart';
import '../text/safe_interpretation.dart';
import '../text/sub_pattern_detector.dart';

/// Gratis-Abschnitt „Erste Beobachtung“.
///
/// Zeigt etwas Echtes, löst aber nichts auf. Die Kerndynamik bleibt dem
/// bezahlten Report vorbehalten, damit der erste bezahlte Absatz neu ist.
class FreeInsightGenerator {
  const FreeInsightGenerator({
    SubPatternDetector detector = const SubPatternDetector(),
    TeaserLineGenerators lineGenerators = const TeaserLineGenerators(),
  }) : _detector = detector,
       _lineGenerators = lineGenerators;

  final SubPatternDetector _detector;
  final TeaserLineGenerators _lineGenerators;

  PremiumInsightSection generate({
    required ScanInput input,
    required SignalProfile profile,
    required AppLanguage language,
  }) {
    final pattern = _detector.detect(input: input, profile: profile);
    final templates = DeterministicTemplateLibrary.freeInsight(
      pattern,
      language,
      relationshipType: input.relationshipType,
    );
    final band = _lineGenerators.severityBand(input: input, profile: profile);

    return PremiumInsightSection(
      title: language.pick(
        de: 'Erste Beobachtung',
        en: 'First observation',
        fa: 'اولین برداشت',
      ),
      body: finalizeTemplate(
        templates[bandVariantIndex(band, templates.length)],
        input,
        language,
      ),
    );
  }
}
