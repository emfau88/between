import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/results/domain/premium_insight_report_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/attraction_glue_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/friction_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/guidance_summary_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/hidden_imbalance_generator.dart';
import 'package:love_insight_scanner/features/results/domain/premium_sections/timing_outlook_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';

void main() {
  const assembler = PremiumInsightReportAssembler(
    coreDynamicGenerator: CoreDynamicGenerator(),
    attractionGlueGenerator: AttractionGlueGenerator(),
    frictionGenerator: FrictionGenerator(),
    hiddenImbalanceGenerator: HiddenImbalanceGenerator(),
    timingOutlookGenerator: TimingOutlookGenerator(),
    guidanceSummaryGenerator: GuidanceSummaryGenerator(),
  );

  const input = ScanInput(personAName: 'Anna', personBName: 'Ben');
  const profile = SignalProfile(
    seed: 1,
    generatorVersion: 'mvp_v1',
    attraction: 80,
    emotionalAlignment: 64,
    tension: 72,
    trustFriction: 61,
    futurePull: 76,
    imbalance: 43,
  );

  test('premium report assembler builds all sections with content', () {
    final report = assembler.assemble(
      input: input,
      profile: profile,
      languageCode: 'en',
    );

    expect(report.sections, hasLength(7));
    expect(
      report.sections.every((section) => section.title.isNotEmpty),
      isTrue,
    );
    expect(report.sections.every((section) => section.body.isNotEmpty), isTrue);
  });

  test('premium report assembler stays locale-aware', () {
    final report = assembler.assemble(
      input: input,
      profile: profile,
      languageCode: 'de',
    );

    expect(report.coreDynamic.title, 'Kerndynamik');
    expect(report.friction.title, 'Was Reibung erzeugt');
    expect(report.guidance.title, 'Orientierung');
  });
}
