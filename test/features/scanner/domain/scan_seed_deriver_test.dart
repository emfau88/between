import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/scanner/domain/current_concern.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';

void main() {
  const generatorVersion = 'mvp_v1';
  const deriver = ScanSeedDeriver(SeedBuilder());

  test('same normalized input gives same seed', () {
    final first = deriver.derive(
      const ScanInput(
        personAName: '  Anna ',
        personBName: 'BEN',
        relationshipType: RelationshipType.situationship,
        currentConcern: CurrentConcern.mixedSignals,
      ),
      generatorVersion: generatorVersion,
    );
    final second = deriver.derive(
      const ScanInput(
        personAName: 'anna',
        personBName: ' ben  ',
        relationshipType: RelationshipType.situationship,
        currentConcern: CurrentConcern.mixedSignals,
      ),
      generatorVersion: generatorVersion,
    );

    expect(first.seed, second.seed);
    expect(first.normalizedInput.personAName, 'anna');
    expect(first.normalizedInput.personBName, 'ben');
  });

  test('meaningful normalized field changes alter the seed', () {
    final base = deriver.derive(
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        relationshipType: RelationshipType.dating,
        currentConcern: CurrentConcern.general,
      ),
      generatorVersion: generatorVersion,
    );
    final changed = deriver.derive(
      const ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        relationshipType: RelationshipType.dating,
        currentConcern: CurrentConcern.trust,
      ),
      generatorVersion: generatorVersion,
    );

    expect(base.seed, isNot(changed.seed));
  });

  test('birthdays normalize to stable date-only tokens', () {
    final derivation = deriver.derive(
      ScanInput(
        personAName: 'Anna',
        personBName: 'Ben',
        personABirthday: DateTime(1995, 6, 1, 12, 30),
        personBBirthday: DateTime(1994, 10, 14, 23, 59),
      ),
      generatorVersion: generatorVersion,
    );

    expect(derivation.normalizedInput.personABirthday, '1995-06-01');
    expect(derivation.normalizedInput.personBBirthday, '1994-10-14');
  });
}
