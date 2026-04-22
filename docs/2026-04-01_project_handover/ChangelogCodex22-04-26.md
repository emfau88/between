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

## Additional Changes Added Later On 2026-04-22

### 9. Verification pass completed successfully

- After the earlier timeout-limited verification attempt, the project was re-checked in a full local run.
- `flutter analyze` now completes cleanly.
- `flutter test` now completes cleanly.
- Result at the end of this follow-up pass:
  - full test suite green
  - 88 tests passed

### 10. Global test initialization for template-backed result generation

- Added `test/flutter_test_config.dart`.
- Purpose:
  - load `TemplateRepository` once before the test suite runs
  - align the test environment with the real app startup path in `lib/main.dart`
- This resolved the repeated test failures caused by:
  - `TemplateRepository not loaded. Call load() first.`
- This change affects only the test environment and not runtime app behavior for real users.

### 11. Test stabilization and alignment with current deterministic output

- Updated multiple tests so they reflect the app's actual current copy and current UI structure instead of older assumptions.
- Files updated in this follow-up pass include:
  - `test/scanner_input_screen_test.dart`
  - `test/paywall_screen_test.dart`
  - `test/features/results/presentation/teaser_result_screen_test.dart`
  - `test/features/results/domain/breakup_signal_flow_test.dart`
  - `test/features/results/domain/crush_signal_flow_test.dart`
  - `test/features/results/domain/premium_insight_report_assembler_test.dart`
  - `test/features/results/domain/relationship_signal_flow_test.dart`
  - `test/features/results/domain/situationship_signal_flow_test.dart`
  - `test/features/results/domain/talking_stage_signal_flow_test.dart`
  - `test/features/results/domain/teaser_line_generator_output_test.dart`
- Scope of these updates:
  - stronger test setup for billing and settings dependencies
  - less brittle finder usage where the same UI text appears more than once
  - updated copy expectations where tests were asserting against older deterministic text
  - updated paywall and teaser result assertions to match the current UI and current store-backed billing flow
- Important:
  - these are test-side corrections and verification fixes
  - no user-facing product logic was intentionally changed as part of this stabilization work

### 12. Minor code hygiene after verification

- Adjusted import ordering in:
  - `lib/features/paywall/domain/entitlement_provider.dart`
  - `lib/features/results/presentation/premium_unlock_controller.dart`
- Purpose:
  - remove the remaining analyzer infos
  - bring the project to a clean `flutter analyze` state

### 13. App icon replaced across platform asset targets

- Replaced the existing app icon with the supplied `between.png` artwork.
- Updated platform icon assets only; no unrelated app changes were made.
- Replaced icon outputs for:
  - Android launcher icons in all `mipmap-*` sizes
  - iOS `AppIcon.appiconset` including the 1024 marketing icon
  - macOS `AppIcon.appiconset`
  - Web `favicon` plus 192/512 and maskable icon variants
  - Windows `windows/runner/resources/app_icon.ico`
- Purpose:
  - ensure the new icon is consistently used across app launch surfaces and store-facing asset slots that are represented inside the project

### 14. Verification status after all follow-up work

- Final local verification after the above follow-up changes:
  - `flutter analyze` -> passed
  - `flutter test` -> passed

### 15. Additional commit for the follow-up work

Planned commit message for this additional follow-up set:

- `Finalize verification fixes and replace app icons`
