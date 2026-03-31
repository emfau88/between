import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'analytics_events.dart';

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return const NoopAnalyticsService();
});

abstract interface class AnalyticsService {
  Future<void> track(AnalyticsEvent event);
}

class NoopAnalyticsService implements AnalyticsService {
  const NoopAnalyticsService();

  @override
  Future<void> track(AnalyticsEvent event) async {}
}
