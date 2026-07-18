import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/domain/settings_repository_provider.dart';
import '../analytics/analytics_events.dart';
import '../analytics/analytics_service.dart';
import 'notification_service.dart';

final notificationOptInProvider =
    NotifierProvider<NotificationOptInController, bool>(
      NotificationOptInController.new,
    );

class NotificationOptInController extends Notifier<bool> {
  @override
  bool build() {
    return ref.watch(settingsRepositoryProvider).loadNotificationsOptIn();
  }

  /// Liefert false, wenn das Einschalten an der System-Permission scheitert.
  Future<bool> setOptIn(bool enabled) async {
    final repository = ref.read(settingsRepositoryProvider);
    final service = ref.read(notificationServiceProvider);

    if (enabled) {
      final granted = await service.requestPermission();
      if (!granted) {
        await repository.saveNotificationsOptIn(false);
        state = false;
        return false;
      }
    }

    await repository.saveNotificationsOptIn(enabled);
    state = enabled;

    if (!enabled) {
      await service.cancelFollowUpCheckin();
    }

    await ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.notificationOptInChanged);
    return true;
  }
}
