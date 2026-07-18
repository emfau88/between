import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/pricing_config.dart';
import '../../history/domain/history_repository_provider.dart';
import '../../history/domain/saved_scan.dart';
import '../../history/presentation/recent_history_provider.dart';
import '../../paywall/domain/billing_purchase_result.dart';
import '../../paywall/domain/entitlement_provider.dart';
import '../domain/current_scan_draft.dart';
import '../domain/insight_generation_providers.dart';
import '../domain/premium_insight_report.dart';
import 'current_premium_scan_provider.dart';
import 'current_scan_draft_provider.dart';

final premiumUnlockControllerProvider = Provider<PremiumUnlockController>((
  ref,
) {
  return PremiumUnlockController(ref);
});

class PremiumUnlockController {
  PremiumUnlockController(this._ref);

  final Ref _ref;

  Future<SavedScan?> unlockCurrentDraft({
    required String offerId,
    required Locale locale,
  }) async {
    final draft = _ref.read(currentScanDraftProvider);
    if (draft == null) {
      return null;
    }

    final hasPremiumAccess = _ref.read(entitlementProvider).hasPremiumAccess;

    if (!hasPremiumAccess) {
      final purchaseResult = await _ref.read(billingAdapterProvider).purchase(
        offerId,
      );
      if (purchaseResult != BillingPurchaseResult.purchased &&
          purchaseResult != BillingPurchaseResult.restored) {
        return null;
      }
    }

    if (_isSubscriptionOffer(offerId)) {
      await _ref.read(entitlementProvider.notifier).grantPremiumAccess();
    }

    final report = _ref
        .read(premiumInsightReportAssemblerProvider)
        .assemble(
          input: draft.input,
          profile: draft.signalProfile,
          languageCode: locale.languageCode.toLowerCase() == 'de' ? 'de' : 'en',
        );

    final savedScan = _buildSavedScan(
      draft: draft,
      report: report,
      locale: locale,
    );
    await _ref.read(historyRepositoryProvider).saveScan(savedScan);
    _ref.invalidate(recentHistoryProvider);
    _ref.read(currentPremiumScanProvider.notifier).setScan(savedScan);
    return savedScan;
  }

  bool _isSubscriptionOffer(String offerId) {
    return pricingPlans
        .where((plan) => plan.productId == offerId)
        .any((plan) => plan.isSubscription);
  }

  SavedScan _buildSavedScan({
    required CurrentScanDraft draft,
    required PremiumInsightReport report,
    required Locale locale,
  }) {
    final timestamp = DateTime.now().toUtc();
    // Dieselbe Id wie der beim Submit gespeicherte Teaser-Eintrag,
    // damit der Unlock ihn ersetzt statt zu duplizieren.
    final id = draft.savedScanId.isNotEmpty
        ? draft.savedScanId
        : '${draft.signalProfile.seed}-${timestamp.millisecondsSinceEpoch}';

    return SavedScan(
      id: id,
      timestampIso8601: timestamp.toIso8601String(),
      localeCode: locale.languageCode,
      input: draft.input,
      signalProfile: draft.signalProfile,
      teaser: draft.insightTeaser,
      premiumUnlocked: true,
      premiumReport: report,
      generatorVersion: draft.generatorVersion,
    );
  }
}
