import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/features/results/domain/locked_teaser_items_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/text/app_language.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';

void main() {
  const generator = LockedTeaserItemsGenerator();

  const calmProfile = SignalProfile(
    seed: 1,
    generatorVersion: 'mvp_v1',
    attraction: 62,
    emotionalAlignment: 55,
    tension: 48,
    trustFriction: 40,
    futurePull: 58,
    imbalance: 34,
  );

  const intenseProfile = SignalProfile(
    seed: 2,
    generatorVersion: 'mvp_v1',
    attraction: 84,
    emotionalAlignment: 61,
    tension: 78,
    trustFriction: 68,
    futurePull: 76,
    imbalance: 64,
  );

  test('generator returns localized locked items for english and german', () {
    final englishItems = generator.generate(
      profile: calmProfile,
      language: AppLanguage.en,
      relationshipType: RelationshipType.crush,
    );
    final germanItems = generator.generate(
      profile: calmProfile,
      language: AppLanguage.de,
      relationshipType: RelationshipType.crush,
    );

    expect(englishItems, isNotEmpty);
    expect(germanItems, isNotEmpty);
    expect(englishItems.first.title, isNot(germanItems.first.title));
    expect(englishItems.first.previewText, contains('This'));
    expect(germanItems.first.previewText, contains('Hier'));
  });

  test('generator can vary locked item count based on profile intensity', () {
    final calmItems = generator.generate(
      profile: calmProfile,
      language: AppLanguage.en,
      relationshipType: RelationshipType.situationship,
    );
    final intenseItems = generator.generate(
      profile: intenseProfile,
      language: AppLanguage.en,
      relationshipType: RelationshipType.situationship,
    );

    expect(calmItems.length, lessThan(intenseItems.length));
    expect(intenseItems.any((item) => item.id == 'guidance'), isTrue);
  });
}
