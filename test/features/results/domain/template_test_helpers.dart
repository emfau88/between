import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/results/domain/text/deterministic_template_library.dart';
import 'package:love_insight_scanner/features/results/domain/text/safe_interpretation.dart';
import 'package:love_insight_scanner/features/results/domain/text/sub_pattern.dart';
import 'package:love_insight_scanner/features/results/domain/text/sub_pattern_detector.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_repository.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';

/// Alle Texte, die eine Teaser-Zeile für dieses Input/Profil annehmen darf:
/// die Templates der erkannten Muster-Familie, nach [softenStatement].
List<String> softenedTemplatesFor({
  required String family,
  required ScanInput input,
  required SignalProfile profile,
  required AppLanguage language,
}) {
  final pattern = detectedPattern(input: input, profile: profile);
  return DeterministicTemplateLibrary.getForPattern(family, pattern, language)
      .map((template) => softenStatement(template, language))
      .toList();
}

List<String> headlineTemplatesFor({
  required ScanInput input,
  required SignalProfile profile,
  required AppLanguage language,
}) {
  final pattern = detectedPattern(input: input, profile: profile);
  return TemplateRepository.instance.get(
    '${TemplateKeys.teaserHeadlinePrefix}${pattern.name}',
    language,
  );
}

SubPattern detectedPattern({
  required ScanInput input,
  required SignalProfile profile,
}) {
  return const SubPatternDetector().detect(input: input, profile: profile);
}
