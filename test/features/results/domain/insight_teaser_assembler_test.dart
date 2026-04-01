import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/results/domain/generator_version.dart';
import 'package:love_insight_scanner/features/results/domain/insight_teaser_assembler.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/teaser_line_generators.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';

void main() {
  const assembler = InsightTeaserAssembler(
    TeaserLineGenerators(),
    LockedTeaserItemsGenerator(),
  );
  const profile = SignalProfile(
    seed: 12345,
    generatorVersion: insightGeneratorVersion,
    attraction: 81,
    emotionalAlignment: 66,
    tension: 77,
    trustFriction: 72,
    futurePull: 79,
    imbalance: 58,
  );
  const input = ScanInput(personAName: 'Anna', personBName: 'Ben');

  test('teaser output is present and deterministic', () {
    final first = assembler.assemble(
      locale: const Locale('en'),
      input: input,
      profile: profile,
    );
    final second = assembler.assemble(
      locale: const Locale('en'),
      input: input,
      profile: profile,
    );

    expect(first, second);
    expect(first.generatorVersion, insightGeneratorVersion);
    expect(first.headline, isNotEmpty);
    expect(first.tensionLine, isNotEmpty);
    expect(first.potentialLine, isNotEmpty);
    expect(first.lockedHook, isNotEmpty);
    expect(first.lockedItems, isNotEmpty);
  });

  test('teaser generation stays locale-correct for english', () {
    final teaser = assembler.assemble(
      locale: const Locale('en'),
      input: input,
      profile: profile,
    );

    expect(RegExp(r"^[A-Za-z ,.'-]+$").hasMatch(teaser.headline), isTrue);
    expect(teaser.lockedHook, contains('locked'));
    expect(teaser.lockedHook, isNot(contains('Gesperrt')));
    expect(teaser.lockedItems.first.previewText, contains('This'));
  });

  test('teaser generation stays locale-correct for german', () {
    final teaser = assembler.assemble(
      locale: const Locale('de'),
      input: input,
      profile: profile,
    );

    expect(teaser.headline, contains(RegExp(r'[A-Za-z]')));
    expect(teaser.lockedHook, contains('Gesperrt'));
    expect(teaser.lockedHook, isNot(contains('locked')));
    expect(teaser.lockedItems.first.previewText, contains('Hier'));
  });
}
