class PremiumInsightSection {
  const PremiumInsightSection({required this.title, required this.body});

  factory PremiumInsightSection.fromJson(Map<String, dynamic> json) {
    return PremiumInsightSection(
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  final String title;
  final String body;

  Map<String, dynamic> toJson() {
    return {'title': title, 'body': body};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is PremiumInsightSection &&
        other.title == title &&
        other.body == body;
  }

  @override
  int get hashCode => Object.hash(title, body);
}
