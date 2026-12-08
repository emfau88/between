import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/router/app_router.dart';
import 'core/analytics/analytics_events.dart';
import 'core/analytics/analytics_service.dart';
import 'core/notifications/notification_service.dart';
import 'core/notifications/pending_deep_link_provider.dart';
import 'features/paywall/domain/entitlement_provider.dart';
import 'features/results/domain/text/template_repository.dart';
import 'features/settings/data/settings_local_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TemplateRepository.instance.load();
  final sharedPreferences = await SharedPreferences.getInstance();

  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(sharedPreferences)],
  );

  final notificationService = container.read(notificationServiceProvider);
  await notificationService.initialize(
    onNotificationTap: (payload) =>
        _handleNotificationPayload(container, payload),
  );
  final launchPayload = await notificationService.takeLaunchPayload();
  if (launchPayload != null) {
    _handleNotificationPayload(container, launchPayload);
  }

  // Hört ab jetzt auf Kauf-Updates und gleicht den Zugang mit Google Play
  // ab: entzieht abgelaufene Abos, schreibt liegengebliebene bezahlte
  // Einzelkäufe gut und bestätigt/verbraucht sie.
  unawaited(container.read(entitlementProvider.notifier).syncWithStore());

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const LoveInsightScannerApp(),
    ),
  );
}

void _handleNotificationPayload(ProviderContainer container, String payload) {
  if (payload != followUpNotificationPayload) {
    return;
  }

  container.read(pendingDeepLinkProvider.notifier).state =
      AppRoute.history.name;
  container
      .read(analyticsServiceProvider)
      .track(AnalyticsEvent.notificationOpened);
}
