class LockedTeaserItem {
  const LockedTeaserItem({
    required this.id,
    required this.title,
    required this.previewText,
    this.premiumTargetKey,
  });

  factory LockedTeaserItem.fromJson(Map<String, dynamic> json) {
    return LockedTeaserItem(
      id: json['id'] as String,
      title: json['title'] as String,
      previewText: json['previewText'] as String,
      premiumTargetKey: json['premiumTargetKey'] as String?,
    );
  }

  final String id;
  final String title;
  final String previewText;
  final String? premiumTargetKey;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'previewText': previewText,
      'premiumTargetKey': premiumTargetKey,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is LockedTeaserItem &&
        other.id == id &&
        other.title == title &&
        other.previewText == previewText &&
        other.premiumTargetKey == premiumTargetKey;
  }

  @override
  int get hashCode => Object.hash(id, title, previewText, premiumTargetKey);
}
