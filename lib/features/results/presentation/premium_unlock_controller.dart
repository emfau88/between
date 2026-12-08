import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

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

enum PremiumUnlockStatus {
  unlocked,
  canceled,

  /// Zahlung beim Store eingegangen, aber noch nicht bestätigt. Wird
  /// gutgeschrieben, sobald sie durch ist.
  pending,

  failed,
  noDraft,
}

class PremiumUnlockResult {
  const PremiumUnlockResult(this.status, [this.savedScan]);

  final PremiumUnlockStatus status;
  final SavedScan? savedScan;
}

class PremiumUnlockController {
  PremiumUnlockController(this._ref);

  final Ref _ref;

  /// Reihenfolge: aktives Abo → offener bezahlter Report → neuer Kauf von
  /// [offerId]. Ein Einzelkauf schaltet genau diesen einen Report frei.
  /// [offerId] darf `null` sein, wenn bereits Zugang besteht.
  Future<PremiumUnlockResult> unlockCurrentDraft({
    required String? offerId,
    required Locale locale,
  }) async {
    final draft = _ref.read(currentScanDraftProvider);
    if (draft == null) {
      return const PremiumUnlockResult(PremiumUnlockStatus.noDraft);
    }

    final entitlement = _ref.read(entitlementProvider.notifier);

    if (!_ref.read(entitlementProvider).canUnlockWithoutPurchase) {
      if (offerId == null) {
        return const PremiumUnlockResult(PremiumUnlockStatus.failed);
      }
      final purchaseResult = await entitlement.purchase(offerId);
      switch (purchaseResult) {
        case BillingPurchaseResult.purchased:
          break;
        case BillingPurchaseResult.pending:
          return const PremiumUnlockResult(PremiumUnlockStatus.pending);
        case BillingPurchaseResult.canceled:
          return const PremiumUnlockResult(PremiumUnlockStatus.canceled);
        case BillingPurchaseResult.failed:
          return const PremiumUnlockResult(PremiumUnlockStatus.failed);
      }
    }

    final access = _ref.read(entitlementProvider);
    final usesCredit = !access.hasPremiumAccess;
    if (usesCredit && access.unlockCredits <= 0) {
      return const PremiumUnlockResult(PremiumUnlockStatus.failed);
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
    // Guthaben erst einlösen, wenn der Report sicher gespeichert ist.
    if (usesCredit) {
      await entitlement.consumeUnlockCredit();
    }
    _ref.invalidate(recentHistoryProvider);
    _ref.read(currentPremiumScanProvider.notifier).setScan(savedScan);
    return PremiumUnlockResult(PremiumUnlockStatus.unlocked, savedScan);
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
