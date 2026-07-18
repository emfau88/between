import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/seed/seed_builder.dart';
import 'package:love_insight_scanner/features/results/domain/generator_version.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_generator.dart';
import 'package:love_insight_scanner/features/results/domain/signal_profile_guardrails.dart';
import 'package:love_insight_scanner/features/scanner/domain/current_concern.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_seed_deriver.dart';

void main() {
  const generator = SignalProfileGenerator(
    seedDeriver: ScanSeedDeriver(SeedBuilder()),
    guardrails: SignalProfileGuardrails(),
  );

  test('deterministic scoring returns same profile for same input', () {
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.relationship,
      currentConcern: CurrentConcern.futurePotential,
    );

    final first = generator.generate(input);
    final second = generator.generate(input);

    expect(first, second);
    expect(first.generatorVersion, insightGeneratorVersion);
  });

  test('different names with same answers only shift scores slightly', () {
    const baseInput = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.relationship,
      currentConcern: CurrentConcern.general,
    );
    const changedInput = ScanInput(
      personAName: 'Charlotte',
      personBName: 'Sebastian',
      relationshipType: RelationshipType.relationship,
      currentConcern: CurrentConcern.general,
    );

    final baseProfile = generator.generate(baseInput);
    final changedProfile = generator.generate(changedInput);

    expect(baseProfile.seed, isNot(changedProfile.seed));
    expect(
      _scores(baseProfile).every((score) => score >= 0 && score <= 100),
      isTrue,
    );
    // Antworten dominieren: Namens-Rauschen bewegt jede Dimension nur wenig
    // (±4 Rauschen je Profil, plus mögliche Guardrail-Verschiebung).
    for (var i = 0; i < 6; i++) {
      expect(
        (_scores(changedProfile)[i] - _scores(baseProfile)[i]).abs(),
        lessThanOrEqualTo(12),
      );
    }
  });

  test('guardrails prevent impossible score combinations', () {
    const guardrails = SignalProfileGuardrails();
    final impossible = SignalProfile(
      seed: 10,
      generatorVersion: insightGeneratorVersion,
      attraction: 10,
      emotionalAlignment: 90,
      tension: 20,
      trustFriction: 96,
      futurePull: 88,
      imbalance: 92,
    );

    final guarded = guardrails.enforce(impossible);

    expect(guarded.trustFriction, lessThan(74));
    expect(guarded.futurePull, lessThan(70));
    expect(guarded.tension, greaterThanOrEqualTo(45));
    expect(guarded.emotionalAlignment, lessThan(76));
    expect(
      _scores(guarded).every((score) => score >= 0 && score <= 100),
      isTrue,
    );
  });
}

List<int> _scores(SignalProfile profile) {
  return [
    profile.attraction,
    profile.emotionalAlignment,
    profile.tension,
    profile.trustFriction,
    profile.futurePull,
    profile.imbalance,
  ];
}
