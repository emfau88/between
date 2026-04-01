import 'premium_insight_section.dart';

class PremiumInsightReport {
  const PremiumInsightReport({
    required this.generatorVersion,
    required this.coreDynamic,
    required this.attractionGlue,
    required this.friction,
    required this.hiddenImbalance,
    required this.timingOutlook,
    required this.guidance,
    required this.redGreenSummary,
  });

  factory PremiumInsightReport.fromJson(Map<String, dynamic> json) {
    return PremiumInsightReport(
      generatorVersion: json['generatorVersion'] as String,
      coreDynamic: PremiumInsightSection.fromJson(
        json['coreDynamic'] as Map<String, dynamic>,
      ),
      attractionGlue: PremiumInsightSection.fromJson(
        json['attractionGlue'] as Map<String, dynamic>,
      ),
      friction: PremiumInsightSection.fromJson(
        json['friction'] as Map<String, dynamic>,
      ),
      hiddenImbalance: PremiumInsightSection.fromJson(
        json['hiddenImbalance'] as Map<String, dynamic>,
      ),
      timingOutlook: PremiumInsightSection.fromJson(
        json['timingOutlook'] as Map<String, dynamic>,
      ),
      guidance: PremiumInsightSection.fromJson(
        json['guidance'] as Map<String, dynamic>,
      ),
      redGreenSummary: PremiumInsightSection.fromJson(
        json['redGreenSummary'] as Map<String, dynamic>,
      ),
    );
  }

  final String generatorVersion;
  final PremiumInsightSection coreDynamic;
  final PremiumInsightSection attractionGlue;
  final PremiumInsightSection friction;
  final PremiumInsightSection hiddenImbalance;
  final PremiumInsightSection timingOutlook;
  final PremiumInsightSection guidance;
  final PremiumInsightSection redGreenSummary;

  List<PremiumInsightSection> get sections => [
    coreDynamic,
    attractionGlue,
    friction,
    hiddenImbalance,
    timingOutlook,
    guidance,
    redGreenSummary,
  ];

  Map<String, dynamic> toJson() {
    return {
      'generatorVersion': generatorVersion,
      'coreDynamic': coreDynamic.toJson(),
      'attractionGlue': attractionGlue.toJson(),
      'friction': friction.toJson(),
      'hiddenImbalance': hiddenImbalance.toJson(),
      'timingOutlook': timingOutlook.toJson(),
      'guidance': guidance.toJson(),
      'redGreenSummary': redGreenSummary.toJson(),
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is PremiumInsightReport &&
        other.generatorVersion == generatorVersion &&
        other.coreDynamic == coreDynamic &&
        other.attractionGlue == attractionGlue &&
        other.friction == friction &&
        other.hiddenImbalance == hiddenImbalance &&
        other.timingOutlook == timingOutlook &&
        other.guidance == guidance &&
        other.redGreenSummary == redGreenSummary;
  }

  @override
  int get hashCode => Object.hash(
    generatorVersion,
    coreDynamic,
    attractionGlue,
    friction,
    hiddenImbalance,
    timingOutlook,
    guidance,
    redGreenSummary,
  );
}
