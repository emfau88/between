import '../../scanner/domain/scan_input.dart';
import '../../scanner/domain/scan_seed_deriver.dart';
import 'generator_version.dart';
import 'scoring/answer_score_weights.dart';
import 'signal_profile.dart';
import 'signal_profile_guardrails.dart';

class SignalProfileGenerator {
  const SignalProfileGenerator({
    required ScanSeedDeriver seedDeriver,
    required SignalProfileGuardrails guardrails,
  }) : _seedDeriver = seedDeriver,
       _guardrails = guardrails;

  final ScanSeedDeriver _seedDeriver;
  final SignalProfileGuardrails _guardrails;

  SignalProfile generate(ScanInput input) {
    final derivation = _seedDeriver.derive(
      input,
      generatorVersion: insightGeneratorVersion,
    );

    final scores =
        baselineFor(input.relationshipType) +
        answerDeltasFor(input) +
        concernNudgeFor(input.currentConcern);
    final seed = derivation.seed;

    final profile = SignalProfile(
      seed: seed,
      generatorVersion: derivation.generatorVersion,
      attraction: _finalize(scores.attraction, seed, 11),
      emotionalAlignment: _finalize(scores.emotionalAlignment, seed, 23),
      tension: _finalize(scores.tension, seed, 37),
      trustFriction: _finalize(scores.trustFriction, seed, 41),
      futurePull: _finalize(scores.futurePull, seed, 53),
      imbalance: _finalize(scores.imbalance, seed, 67),
    );

    return _guardrails.enforce(profile);
  }

  // Kleines seed-basiertes Rauschen (±4), damit gleiche Antworten bei
  // unterschiedlichen Paaren nicht exakt dieselben Zahlen ergeben.
  int _finalize(int score, int seed, int salt) {
    final hash = ((seed ~/ (salt + 3)) + (seed % (97 + salt))) & 0x7fffffff;
    final noise = (hash % 9) - 4;
    return (score + noise).clamp(10, 92);
  }
}
