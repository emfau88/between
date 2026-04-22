import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/play_billing_adapter.dart';
import '../../settings/domain/settings_repository_provider.dart';
import 'billing_adapter.dart';
import 'billing_product.dart';
import 'billing_purchase_result.dart';
import 'entitlement_state.dart';

final billingAdapterProvider = Provider<BillingAdapter>((ref) {
  final adapter = PlayBillingAdapter();
  ref.onDispose(() {
    adapter.dispose();
  });
  return adapter;
});

final billingProductsProvider = FutureProvider<List<BillingProduct>>((ref) async {
  return ref.watch(billingAdapterProvider).loadProducts();
});

final entitlementProvider =
    NotifierProvider<EntitlementController, EntitlementState>(
      EntitlementController.new,
    );

class EntitlementController extends Notifier<EntitlementState> {
  @override
  EntitlementState build() {
    final hasPremiumAccess = ref
        .watch(settingsRepositoryProvider)
        .loadPremiumAccess();
    return EntitlementState(hasPremiumAccess: hasPremiumAccess);
  }

  Future<void> restorePurchases() async {
    if (state.isRestoring) {
      return;
    }

    state = state.copyWith(isRestoring: true);

    try {
      final result = await ref.read(billingAdapterProvider).restorePurchases();
      if (result == BillingPurchaseResult.purchased ||
          result == BillingPurchaseResult.restored) {
        await grantPremiumAccess();
      }
    } finally {
      state = state.copyWith(isRestoring: false);
    }
  }

  Future<void> grantPremiumAccess() async {
    state = state.copyWith(hasPremiumAccess: true);
    await ref.read(settingsRepositoryProvider).savePremiumAccess(true);
  }

  void setUnlocking(bool isUnlocking) {
    state = state.copyWith(isUnlocking: isUnlocking);
  }
}
