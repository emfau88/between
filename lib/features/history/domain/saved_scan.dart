import '../../results/domain/insight_teaser.dart';
import '../../results/domain/premium_insight_report.dart';
import '../../results/domain/signal_profile.dart';
import '../../scanner/domain/scan_input.dart';

class SavedScan {
  const SavedScan({
    required this.id,
    required this.timestampIso8601,
    required this.localeCode,
    required this.input,
    required this.signalProfile,
    required this.teaser,
    required this.premiumUnlocked,
    required this.generatorVersion,
    this.premiumReport,
  });

  factory SavedScan.fromJson(Map<String, dynamic> json) {
    return SavedScan(
      id: json['id'] as String,
      timestampIso8601: json['timestampIso8601'] as String,
      localeCode: json['localeCode'] as String,
      input: ScanInput.fromJson(json['input'] as Map<String, dynamic>),
      signalProfile: SignalProfile.fromJson(
        json['signalProfile'] as Map<String, dynamic>,
      ),
      teaser: InsightTeaser.fromJson(json['teaser'] as Map<String, dynamic>),
      premiumUnlocked: json['premiumUnlocked'] as bool? ?? false,
      premiumReport: json['premiumReport'] == null
          ? null
          : PremiumInsightReport.fromJson(
              json['premiumReport'] as Map<String, dynamic>,
            ),
      generatorVersion: json['generatorVersion'] as String,
    );
  }

  final String id;
  final String timestampIso8601;
  final String localeCode;
  final ScanInput input;
  final SignalProfile signalProfile;
  final InsightTeaser teaser;
  final bool premiumUnlocked;
  final PremiumInsightReport? premiumReport;
  final String generatorVersion;

  DateTime get timestamp => DateTime.parse(timestampIso8601);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestampIso8601': timestampIso8601,
      'localeCode': localeCode,
      'input': input.toJson(),
      'signalProfile': signalProfile.toJson(),
      'teaser': teaser.toJson(),
      'premiumUnlocked': premiumUnlocked,
      'premiumReport': premiumReport?.toJson(),
      'generatorVersion': generatorVersion,
    };
  }
}
