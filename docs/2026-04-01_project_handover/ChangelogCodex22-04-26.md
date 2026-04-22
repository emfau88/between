# Changelog Codex 22-04-26

Date: 2026-04-22

Purpose:
This entry documents the Play Store billing preparation work and the upload-version bump that were added so the app can be wired to Google Play Console products and tested against real store products.

## Upload Version Bump

- Updated `pubspec.yaml` from `1.0.0+6` to `1.0.0+7`.
- Purpose: prepare the next distinct Android upload for Google Play Console.

## Billing Integration Preparation

### 1. Dependency and platform wiring

- Added `in_app_purchase` to `pubspec.yaml`.
- Ran dependency resolution, which updated `pubspec.lock`.
- Flutter plugin registration changed accordingly, including `macos/Flutter/GeneratedPluginRegistrant.swift`.
- Note: the app target for the requested Google Play Console preparation is Android billing, but plugin registration files updated as part of dependency integration.

### 2. Billing domain model and adapter contract

- Extended `lib/features/paywall/domain/billing_adapter.dart`.
- The adapter no longer exposes only empty `purchase` and `restore` calls.
- It now defines three billing capabilities:
  - loading products from the store
  - purchasing a selected product
  - restoring prior purchases
- Added `lib/features/paywall/domain/billing_product.dart` as a normalized internal product model for paywall rendering.
- Added `lib/features/paywall/domain/billing_purchase_result.dart` so the unlock flow can react to explicit billing outcomes such as purchased, restored, canceled, or failed.

### 3. Real Play Billing adapter

- Added `lib/features/paywall/data/play_billing_adapter.dart`.
- This adapter uses `InAppPurchase.instance` instead of the previous fake no-op adapter.
- Implemented product loading through the configured product IDs from `lib/core/config/pricing_config.dart`.
- Implemented purchase stream listening so store purchase updates can complete the app-side purchase flow.
- Implemented purchase completion handling via `completePurchase`.
- Implemented restore handling via `restorePurchases`.
- Mapped incoming store events into internal billing results.
- Kept the static pricing config as the source of product IDs and product-type metadata, while the actual visible offer data now comes from Google Play product details.

### 4. Fake adapter behavior updated for tests and fallback contract compatibility

- Updated `lib/features/paywall/data/fake_billing_adapter.dart`.
- It now matches the expanded adapter contract.
- It returns explicit failure results instead of pretending that empty methods are sufficient.

### 5. Paywall product loading changed from static UI data to store-backed data

- Reworked `lib/features/paywall/presentation/paywall_offers_provider.dart`.
- Before this change, the paywall always rendered local static offers.
- After this change, the paywall requests billing products from the billing adapter and maps them into UI offers.
- This means the visible paywall can now reflect actual Play Console products once they exist and are available to the build.

### 6. Paywall screen updated for product loading and restore state

- Updated `lib/features/paywall/presentation/paywall_screen.dart`.
- The screen now handles async billing-product loading.
- Added loading and unavailable-product states for the offer section.
- Kept the overall paywall flow intact, but changed the offer source from mock config output to billing-product output.
- Restore is now routed through the entitlement/billing layer instead of a local placeholder delay.
- Unlock navigation no longer always proceeds automatically; it now depends on a successful purchase/unlock result.

### 7. Unlock flow hardened against false premium unlocks

- Updated `lib/features/results/presentation/premium_unlock_controller.dart`.
- Previously, the flow called `purchase(offerId)` and then immediately granted premium access and created the premium report regardless of real store confirmation.
- Now the flow checks the returned billing result first.
- Premium report creation only proceeds if the billing result is `purchased` or `restored`.
- Subscription offers are additionally recognized through `pricing_config.dart`, so persistent premium access can be granted for subscription-based products.

### 8. Premium entitlement persistence

- Updated:
  - `lib/features/paywall/domain/entitlement_provider.dart`
  - `lib/features/settings/domain/settings_repository.dart`
  - `lib/features/settings/data/shared_preferences_settings_repository.dart`
  - `lib/features/settings/data/settings_local_storage.dart`
- Added minimal persisted premium-access storage in shared preferences.
- Purpose:
  - keep subscription-style premium entitlement from being only in-memory
  - allow restored or purchased premium access to survive app restarts
- This is intentionally scoped to the existing local architecture and does not introduce a broader backend entitlement system.

## Test Adjustments

- Updated `test/paywall_screen_test.dart`.
- Updated `test/scanner_input_screen_test.dart`.
- These adjustments align the tests with the new billing contract and the fact that paywall offers are now loaded through the billing adapter rather than hard-coded static UI data.

## Intended Product IDs For Play Console

The current code expects these product IDs from `lib/core/config/pricing_config.dart`:

- `single_unlock`
- `subscription_monthly`
- `subscription_yearly`

These IDs should be created consistently in Google Play Console so the billing adapter can query and render them.

## Scope Notes

- No unrelated feature work was added intentionally.
- The work was limited to billing preparation, paywall wiring, entitlement persistence, tests directly affected by billing changes, and the upload version bump.
- Existing non-billing product behavior was left alone as far as possible within this preparation pass.

## Verification Notes

- `flutter pub get` completed successfully after adding the billing dependency.
- Full `flutter analyze` / `dart analyze` / widget-test verification did not complete in this environment because the commands timed out.

## Commit Record

Planned commit message for this change set:

- `Prepare Google Play billing integration and bump upload version`
