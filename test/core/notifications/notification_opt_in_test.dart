import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:love_insight_scanner/core/notifications/notification_opt_in_provider.dart';
import 'package:love_insight_scanner/core/notifications/notification_service.dart';
import 'package:love_insight_scanner/features/history/domain/scan_history_recorder.dart';
import 'package:love_insight_scanner/features/results/domain/insight_generation_providers.dart';
import 'package:love_insight_scanner/features/scanner/domain/relationship_type.dart';
import 'package:love_insight_scanner/features/scanner/domain/scan_input.dart';
import 'package:love_insight_scanner/features/settings/data/settings_local_storage.dart';
import 'package:love_insight_scanner/features/settings/domain/settings_repository_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNotificationService implements NotificationService {
  _FakeNotificationService({this.permissionGranted = true});

  final bool permissionGranted;
  int scheduleCount = 0;
  int cancelCount = 0;
  Duration? lastDelay;
  String? lastTitle;

  @override
  Future<void> initialize({
    required void Function(String payload) onNotificationTap,
  }) async {}

  @override
  Future<String?> takeLaunchPayload() async => null;

  @override
  Future<bool> requestPermission() async => permissionGranted;

  @override
  Future<void> scheduleFollowUpCheckin({
    required Duration delay,
    required String title,
    required String body,
  }) async {
    scheduleCount++;
    lastDelay = delay;
    lastTitle = title;
  }

  @override
  Future<void> cancelFollowUpCheckin() async {
    cancelCount++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(ProviderContainer, _FakeNotificationService)> createContainer({
    bool permissionGranted = true,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = _FakeNotificationService(
      permissionGranted: permissionGranted,
    );
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        notificationServiceProvider.overrideWithValue(service),
      ],
    );
    addTearDown(container.dispose);
    return (container, service);
  }

  test('opt-in persists when permission is granted', () async {
    final (container, _) = await createContainer();

    final succeeded = await container
        .read(notificationOptInProvider.notifier)
        .setOptIn(true);

    expect(succeeded, isTrue);
    expect(container.read(notificationOptInProvider), isTrue);
    expect(
      container.read(settingsRepositoryProvider).loadNotificationsOptIn(),
      isTrue,
    );
  });

  test('denied permission keeps opt-in off', () async {
    final (container, service) = await createContainer(
      permissionGranted: false,
    );

    final succeeded = await container
        .read(notificationOptInProvider.notifier)
        .setOptIn(true);

    expect(succeeded, isFalse);
    expect(container.read(notificationOptInProvider), isFalse);
    expect(service.scheduleCount, 0);
  });

  test('opting out cancels the scheduled notification', () async {
    final (container, service) = await createContainer();
    final controller = container.read(notificationOptInProvider.notifier);

    await controller.setOptIn(true);
    await controller.setOptIn(false);

    expect(container.read(notificationOptInProvider), isFalse);
    expect(service.cancelCount, 1);
  });

  test('recorder schedules follow-up only with active opt-in', () async {
    final (container, service) = await createContainer();
    const input = ScanInput(
      personAName: 'Anna',
      personBName: 'Ben',
      relationshipType: RelationshipType.crush,
    );
    final factory = container.read(currentScanDraftFactoryProvider);
    final recorder = container.read(scanHistoryRecorderProvider);

    await recorder.recordDraft(
      factory.create(input: input, locale: const Locale('de')),
      const Locale('de'),
    );
    expect(service.scheduleCount, 0);

    await container.read(notificationOptInProvider.notifier).setOptIn(true);
    await recorder.recordDraft(
      factory.create(input: input, locale: const Locale('de')),
      const Locale('de'),
    );

    expect(service.scheduleCount, 1);
    expect(service.lastDelay, const Duration(days: 4));
    expect(service.lastTitle, 'Zeit für einen Verlaufs-Check');
  });
}
