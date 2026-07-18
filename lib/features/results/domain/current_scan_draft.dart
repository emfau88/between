import '../../scanner/domain/scan_input.dart';
import 'insight_teaser.dart';
import 'premium_insight_section.dart';
import 'signal_profile.dart';

class CurrentScanDraft {
  const CurrentScanDraft({
    required this.input,
    required this.signalProfile,
    required this.insightTeaser,
    required this.generatorVersion,
    this.coreDynamic,
    this.savedScanId = '',
  });

  final ScanInput input;
  final SignalProfile signalProfile;
  final InsightTeaser insightTeaser;
  final String generatorVersion;
  final PremiumInsightSection? coreDynamic;

  /// History-Eintrags-Id; wird beim Erzeugen des Drafts gemintet, damit
  /// Teaser-Speicherung und späterer Unlock denselben Eintrag treffen.
  final String savedScanId;
}
