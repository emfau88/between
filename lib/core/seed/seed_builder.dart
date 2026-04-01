class SeedBuilder {
  const SeedBuilder();

  int build(Iterable<String> segments) {
    var hash = 2166136261;

    for (final segment in segments) {
      for (final codeUnit in segment.codeUnits) {
        hash ^= codeUnit;
        hash = (hash * 16777619) & 0x7fffffff;
      }

      hash ^= 124;
      hash = (hash * 16777619) & 0x7fffffff;
    }

    return hash;
  }
}
