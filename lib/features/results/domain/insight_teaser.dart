class InsightTeaser {
  const InsightTeaser({
    required this.generatorVersion,
    required this.headline,
    required this.tensionLine,
    required this.potentialLine,
    required this.lockedHook,
  });

  final String generatorVersion;
  final String headline;
  final String tensionLine;
  final String potentialLine;
  final String lockedHook;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is InsightTeaser &&
        other.generatorVersion == generatorVersion &&
        other.headline == headline &&
        other.tensionLine == tensionLine &&
        other.potentialLine == potentialLine &&
        other.lockedHook == lockedHook;
  }

  @override
  int get hashCode => Object.hash(
    generatorVersion,
    headline,
    tensionLine,
    potentialLine,
    lockedHook,
  );
}
