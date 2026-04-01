class InsightTeaser {
  const InsightTeaser({
    required this.generatorVersion,
    required this.headline,
    required this.tensionLine,
    required this.potentialLine,
    required this.lockedHook,
  });

  factory InsightTeaser.fromJson(Map<String, dynamic> json) {
    return InsightTeaser(
      generatorVersion: json['generatorVersion'] as String,
      headline: json['headline'] as String,
      tensionLine: json['tensionLine'] as String,
      potentialLine: json['potentialLine'] as String,
      lockedHook: json['lockedHook'] as String,
    );
  }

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

  Map<String, dynamic> toJson() {
    return {
      'generatorVersion': generatorVersion,
      'headline': headline,
      'tensionLine': tensionLine,
      'potentialLine': potentialLine,
      'lockedHook': lockedHook,
    };
  }
}
