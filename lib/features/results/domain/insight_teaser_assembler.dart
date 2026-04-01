import 'dart:ui';

import '../../scanner/domain/scan_input.dart';
import 'generator_version.dart';
import 'insight_teaser.dart';
import 'signal_profile.dart';
import 'teaser_line_generators.dart';
import 'teaser_templates/insight_teaser_templates_de.dart';
import 'teaser_templates/insight_teaser_templates_en.dart';

class InsightTeaserAssembler {
  const InsightTeaserAssembler(this._lineGenerators);

  final TeaserLineGenerators _lineGenerators;

  InsightTeaser assemble({
    required Locale locale,
    required ScanInput input,
    required SignalProfile profile,
  }) {
    final languageCode = locale.languageCode.toLowerCase() == 'de'
        ? 'de'
        : 'en';
    final headlineTemplates = languageCode == 'de'
        ? insightTeaserHeadlineTemplatesDe
        : insightTeaserHeadlineTemplatesEn;
    final variantIndex = _variantIndex(
      profile.seed,
      input.personAName,
      input.personBName,
    );

    return InsightTeaser(
      generatorVersion: insightGeneratorVersion,
      headline: headlineTemplates[variantIndex % headlineTemplates.length],
      tensionLine: _lineGenerators.tensionLine(
        profile: profile,
        languageCode: languageCode,
        relationshipType: input.relationshipType,
      ),
      potentialLine: _lineGenerators.potentialLine(
        profile: profile,
        languageCode: languageCode,
        relationshipType: input.relationshipType,
      ),
      lockedHook: _lineGenerators.lockedHook(
        profile: profile,
        languageCode: languageCode,
        relationshipType: input.relationshipType,
      ),
    );
  }

  int _variantIndex(int seed, String personAName, String personBName) {
    return seed + personAName.length + (personBName.length * 3);
  }
}
