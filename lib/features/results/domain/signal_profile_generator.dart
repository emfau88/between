import '../../scanner/domain/current_concern.dart';
import '../../scanner/domain/relationship_type.dart';
import '../../scanner/domain/scan_input.dart';
import '../../scanner/domain/scan_seed_derivation.dart';
import '../../scanner/domain/scan_seed_deriver.dart';
import 'generator_version.dart';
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

    final profile = SignalProfile(
      seed: derivation.seed,
      generatorVersion: derivation.generatorVersion,
      attraction: _scoreFor(derivation, 11, 30, 34, 11),
      emotionalAlignment: _scoreFor(derivation, 23, 26, 30, 17),
      tension: _scoreFor(derivation, 37, 24, 28, 25),
      trustFriction: _scoreFor(derivation, 41, 20, 24, 21),
      futurePull: _scoreFor(derivation, 53, 24, 30, 15),
      imbalance: _scoreFor(derivation, 67, 18, 26, 29),
    );

    return _guardrails.enforce(profile);
  }

  int _scoreFor(
    ScanSeedDerivation derivation,
    int salt,
    int base,
    int span,
    int relationalWeight,
  ) {
    final normalized = derivation.normalizedInput;
    final seed = derivation.seed;
    final hash = ((seed ~/ (salt + 3)) + (seed % (97 + salt))) & 0x7fffffff;
    final baseScore = base + (hash % span);

    final nameInfluence =
        ((normalized.personAName.length * (salt + 5)) +
            (normalized.personBName.length * (salt + 7))) %
        12;
    final dateInfluence =
        (normalized.personABirthday.codeUnits.fold<int>(
              0,
              (sum, unit) => sum + unit,
            ) +
            normalized.personBBirthday.codeUnits.fold<int>(
              0,
              (sum, unit) => sum + unit,
            )) %
        10;
    final relationshipInfluence =
        _relationshipOffset(normalized.relationshipType, salt) +
        relationalWeight;
    final concernInfluence = _concernOffset(normalized.currentConcern, salt);

    return (baseScore +
            nameInfluence +
            dateInfluence +
            relationshipInfluence +
            concernInfluence)
        .clamp(0, 100);
  }

  int _relationshipOffset(String relationshipType, int salt) {
    switch (_parseRelationshipType(relationshipType)) {
      case RelationshipType.talkingStage:
        return 4 + (salt % 3);
      case RelationshipType.situationship:
        return 8 + (salt % 5);
      case RelationshipType.dating:
        return 10 - (salt % 2);
      case RelationshipType.relationship:
        return 12 - (salt % 4);
      case RelationshipType.breakupEx:
        return 6 + (salt % 6);
      case RelationshipType.crush:
        return 7 + (salt % 4);
      case RelationshipType.undefined:
        return 5 + (salt % 2);
    }
  }

  int _concernOffset(String currentConcern, int salt) {
    switch (_parseCurrentConcern(currentConcern)) {
      case CurrentConcern.trust:
        return 8 + (salt % 3);
      case CurrentConcern.mixedSignals:
        return 10 + (salt % 5);
      case CurrentConcern.futurePotential:
        return 7 + (salt % 4);
      case CurrentConcern.commitment:
        return 6 + (salt % 3);
      case CurrentConcern.emotionalDistance:
        return 9 + (salt % 4);
      case CurrentConcern.reunion:
        return 11 + (salt % 2);
      case CurrentConcern.redFlags:
        return 12 + (salt % 5);
      case CurrentConcern.general:
        return 5 + (salt % 2);
    }
  }

  RelationshipType _parseRelationshipType(String value) {
    for (final type in RelationshipType.values) {
      if (type.name == value) {
        return type;
      }
    }

    return RelationshipType.undefined;
  }

  CurrentConcern _parseCurrentConcern(String value) {
    for (final concern in CurrentConcern.values) {
      if (concern.name == value) {
        return concern;
      }
    }

    return CurrentConcern.general;
  }
}
