import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/fake_billing_adapter.dart';
import 'billing_adapter.dart';
import 'entitlement_state.dart';

final billingAdapterProvider = Provider<BillingAdapter>((ref) {
  return const FakeBillingAdapter();
});

final entitlementProvider =
    NotifierProvider<EntitlementController, EntitlementState>(
      EntitlementController.new,
    );

class EntitlementController extends Notifier<EntitlementState> {
  @override
  EntitlementState build() {
    return const EntitlementState();
  }

  Future<void> restorePurchases() async {
    if (state.isRestoring) {
      return;
    }

    state = state.copyWith(isRestoring: true);

    try {
      await ref.read(billingAdapterProvider).restorePurchases();
    } finally {
      state = state.copyWith(isRestoring: false);
    }
  }

  void grantPremiumAccess() {
    state = state.copyWith(hasPremiumAccess: true);
  }

  void setUnlocking(bool isUnlocking) {
    state = state.copyWith(isUnlocking: isUnlocking);
  }
}
