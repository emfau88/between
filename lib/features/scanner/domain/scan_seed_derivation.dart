import 'normalized_scan_input.dart';

class ScanSeedDerivation {
  const ScanSeedDerivation({
    required this.normalizedInput,
    required this.seed,
    required this.generatorVersion,
  });

  final NormalizedScanInput normalizedInput;
  final int seed;
  final String generatorVersion;
}
