import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics_events.dart';
import '../../../core/analytics/analytics_service.dart';
import '../../../core/notifications/notification_opt_in_provider.dart';
import '../../../core/notifications/notification_service.dart';
import '../../results/domain/current_scan_draft.dart';
import '../presentation/recent_history_provider.dart';
import 'history_repository_provider.dart';
import 'saved_scan.dart';

final scanHistoryRecorderProvider = Provider<ScanHistoryRecorder>((ref) {
  return ScanHistoryRecorder(ref);
});

/// Speichert jeden abgeschlossenen Scan in der History — auch ohne Unlock.
/// Der spätere Unlock ersetzt den Eintrag über dieselbe [CurrentScanDraft.savedScanId].
class ScanHistoryRecorder {
  const ScanHistoryRecorder(this._ref);

  final Ref _ref;

  Future<void> recordDraft(CurrentScanDraft draft, Locale locale) async {
    if (draft.savedScanId.isEmpty) {
      return;
    }

    final timestamp = DateTime.now().toUtc();
    final savedScan = SavedScan(
      id: draft.savedScanId,
      timestampIso8601: timestamp.toIso8601String(),
      localeCode: locale.languageCode,
      input: draft.input,
      signalProfile: draft.signalProfile,
      teaser: draft.insightTeaser,
      premiumUnlocked: false,
      premiumReport: null,
      generatorVersion: draft.generatorVersion,
    );

    await _ref.read(historyRepositoryProvider).saveScan(savedScan);
    _ref.invalidate(recentHistoryProvider);
    await _rescheduleFollowUpCheckin(locale);
  }

  /// Bei aktivem Opt-in nach jedem Scan die eine Follow-up-Notification
  /// neu planen (~4 Tage nach dem letzten Scan).
  Future<void> _rescheduleFollowUpCheckin(Locale locale) async {
    if (!_ref.read(notificationOptInProvider)) {
      return;
    }

    final isDe = locale.languageCode == 'de';
    await _ref.read(notificationServiceProvider).scheduleFollowUpCheckin(
      delay: const Duration(days: 4),
      title: isDe
          ? 'Zeit für einen Verlaufs-Check'
          : 'Time for a follow-up check',
      body: isDe
          ? 'Hat sich etwas verändert? Ein kurzer Check zeigt dir, wohin es sich bewegt.'
          : 'Has anything changed? A quick check shows you where things are heading.',
    );
    await _ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.notificationScheduled);
  }
}
