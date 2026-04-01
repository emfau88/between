import '../../../core/seed/seed_builder.dart';
import 'normalized_scan_input.dart';
import 'scan_input.dart';
import 'scan_seed_derivation.dart';

class ScanSeedDeriver {
  const ScanSeedDeriver(this._seedBuilder);

  final SeedBuilder _seedBuilder;

  ScanSeedDerivation derive(
    ScanInput input, {
    required String generatorVersion,
  }) {
    final normalizedInput = NormalizedScanInput.fromScanInput(input);
    final seed = _seedBuilder.build(
      normalizedInput.seedSegments(generatorVersion),
    );

    return ScanSeedDerivation(
      normalizedInput: normalizedInput,
      seed: seed,
      generatorVersion: generatorVersion,
    );
  }
}
