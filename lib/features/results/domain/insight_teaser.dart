import 'locked_teaser_item.dart';

class InsightTeaser {
  const InsightTeaser({
    required this.generatorVersion,
    required this.headline,
    required this.tensionLine,
    required this.potentialLine,
    required this.lockedHook,
    required this.lockedItems,
  });

  factory InsightTeaser.fromJson(Map<String, dynamic> json) {
    return InsightTeaser(
      generatorVersion: json['generatorVersion'] as String,
      headline: json['headline'] as String,
      tensionLine: json['tensionLine'] as String,
      potentialLine: json['potentialLine'] as String,
      lockedHook: json['lockedHook'] as String,
      lockedItems: (json['lockedItems'] as List<dynamic>? ?? const [])
          .map((item) => LockedTeaserItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  final String generatorVersion;
  final String headline;
  final String tensionLine;
  final String potentialLine;
  final String lockedHook;
  final List<LockedTeaserItem> lockedItems;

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
        other.lockedHook == lockedHook &&
        _listEquals(other.lockedItems, lockedItems);
  }

  @override
  int get hashCode => Object.hash(
    generatorVersion,
    headline,
    tensionLine,
    potentialLine,
    lockedHook,
    Object.hashAll(lockedItems),
  );

  Map<String, dynamic> toJson() {
    return {
      'generatorVersion': generatorVersion,
      'headline': headline,
      'tensionLine': tensionLine,
      'potentialLine': potentialLine,
      'lockedHook': lockedHook,
      'lockedItems': lockedItems.map((item) => item.toJson()).toList(),
    };
  }

  static bool _listEquals(
    List<LockedTeaserItem> first,
    List<LockedTeaserItem> second,
  ) {
    if (first.length != second.length) {
      return false;
    }

    for (var index = 0; index < first.length; index++) {
      if (first[index] != second[index]) {
        return false;
      }
    }

    return true;
  }
}
