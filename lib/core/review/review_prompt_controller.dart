import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';

import '../../features/settings/domain/settings_repository_provider.dart';
import '../analytics/analytics_events.dart';
import '../analytics/analytics_service.dart';

/// Abstraktion über das in_app_review-Plugin, damit die Gating-Logik
/// ohne Plattform-Kanäle testbar bleibt.
abstract interface class InAppReviewLauncher {
  Future<bool> isAvailable();
  Future<void> requestReview();
}

class PluginInAppReviewLauncher implements InAppReviewLauncher {
  const PluginInAppReviewLauncher();

  @override
  Future<bool> isAvailable() => InAppReview.instance.isAvailable();

  @override
  Future<void> requestReview() => InAppReview.instance.requestReview();
}

final inAppReviewLauncherProvider = Provider<InAppReviewLauncher>((ref) {
  return const PluginInAppReviewLauncher();
});

final reviewPromptControllerProvider = Provider<ReviewPromptController>((ref) {
  return ReviewPromptController(ref);
});

/// Fragt höchstens einmal pro Installation nach einer Bewertung:
/// ab dem zweiten abgeschlossenen Scan oder direkt nach einem Unlock.
/// Play entscheidet selbst, ob der Dialog tatsächlich erscheint.
class ReviewPromptController {
  const ReviewPromptController(this._ref);

  static const _minScansForPrompt = 2;

  final Ref _ref;

  Future<void> registerScanCompleted() async {
    final repository = _ref.read(settingsRepositoryProvider);
    final count = repository.loadCompletedScanCount() + 1;
    await repository.saveCompletedScanCount(count);

    if (count >= _minScansForPrompt) {
      await _maybePrompt();
    }
  }

  Future<void> promptAfterUnlock() {
    return _maybePrompt();
  }

  Future<void> _maybePrompt() async {
    final repository = _ref.read(settingsRepositoryProvider);
    if (repository.loadReviewPrompted()) {
      return;
    }

    final launcher = _ref.read(inAppReviewLauncherProvider);
    if (!await launcher.isAvailable()) {
      return;
    }

    await repository.saveReviewPrompted(true);
    await _ref
        .read(analyticsServiceProvider)
        .track(AnalyticsEvent.reviewPromptRequested);
    await launcher.requestReview();
  }
}
