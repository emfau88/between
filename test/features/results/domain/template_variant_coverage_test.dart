import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/results/domain/text/sub_pattern.dart';
import 'package:love_insight_scanner/features/results/domain/text/template_keys.dart';

void main() {
  late Map<String, dynamic> de;
  late Map<String, dynamic> en;

  setUpAll(() {
    de = json.decode(File('assets/templates_de.json').readAsStringSync())
        as Map<String, dynamic>;
    en = json.decode(File('assets/templates_en.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  test('DE and EN template keys are identical', () {
    expect(de.keys.toSet(), en.keys.toSet());
  });

  test('every key has matching non-empty variant counts in both languages', () {
    for (final key in en.keys) {
      final enList = List<String>.from(en[key] as List);
      final deList = List<String>.from(de[key] as List);
      expect(enList, isNotEmpty, reason: 'EN $key empty');
      expect(deList.length, enList.length, reason: 'variant count differs: $key');
      expect(enList.every((v) => v.trim().isNotEmpty), isTrue, reason: 'EN $key');
      expect(deList.every((v) => v.trim().isNotEmpty), isTrue, reason: 'DE $key');
    }
  });

  test('every sub pattern has at least 3 headline variants', () {
    for (final pattern in SubPattern.values) {
      final key = '${TemplateKeys.teaserHeadlinePrefix}${pattern.name}';
      expect(en.containsKey(key), isTrue, reason: 'missing $key');
      expect((en[key] as List).length, greaterThanOrEqualTo(3), reason: key);
    }
  });

  test('teaser families carry 4 variants, premium families at least 2', () {
    const teaserFamilies = [
      TemplateKeys.teaserTension,
      TemplateKeys.teaserPotential,
      TemplateKeys.teaserLockedHook,
    ];
    const premiumFamilies = [
      TemplateKeys.coreDynamic,
      TemplateKeys.attraction,
      TemplateKeys.friction,
      TemplateKeys.imbalance,
      TemplateKeys.timing,
      TemplateKeys.contradiction,
      TemplateKeys.guidance,
      TemplateKeys.summary,
    ];

    for (final pattern in SubPattern.values) {
      for (final family in teaserFamilies) {
        expect(
          (en['${family}_${pattern.name}'] as List).length,
          4,
          reason: '${family}_${pattern.name}',
        );
      }
      for (final family in premiumFamilies) {
        expect(
          (en['${family}_${pattern.name}'] as List).length,
          greaterThanOrEqualTo(2),
          reason: '${family}_${pattern.name}',
        );
      }
    }
  });

  test('fallback headline keys are still present', () {
    for (final key in [
      TemplateKeys.teaserHeadlines,
      TemplateKeys.crushTeaserHeadlines,
      TemplateKeys.breakupTeaserHeadlines,
    ]) {
      expect(en.containsKey(key), isTrue, reason: key);
      expect(de.containsKey(key), isTrue, reason: key);
    }
  });
}
