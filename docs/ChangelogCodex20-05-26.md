# Changelog — 2026-05-20

This entry documents the visual quality, conversion, and test-suite improvements made in the session on 2026-05-20. All changes build on the existing architecture without restructuring the app. The session goal was: significantly improve the free-screen experience, the paywall, and establish a reusable automated regression test suite.

---

## 1. Radar-Chart Score Visualization (`lib/shared/widgets/signal_radar_chart.dart` — NEW)

Added a new `SignalRadarChart` StatefulWidget that renders the 6 signal dimensions visually for the first time in the app.

### What was built

- Custom `CustomPainter` (`_RadarPainter`) drawing a 6-axis hexagonal radar chart
- Axes: Attraction, Emotional Alignment, Tension, Trust Friction, Future Pull, Imbalance
- Animation: `AnimationController` 1.6s, `Curves.easeOutCubic`, Tween 0.0 → 1.0
- Fill: `AppColors.primaryAccent` at 0.18 opacity; stroke at 0.85 opacity
- Glow effect: second stroke behind the data shape, wider and more transparent
- Vertex dots: small filled circles at each data point
- Axis labels: drawn outside the hexagon in 9px `AppColors.textMuted`
- Below the chart: `_ScoreChips` — a Wrap row of 6 animated count-up chips
  - Each chip: label + animating number (0 → real value, 1.2s, `AnimatedBuilder`)
  - Chip style: `AppColors.cardBackground` / `AppColors.cardBorder` border / `AppColors.primaryAccent` number

### Why

Signal scores existed in the domain layer but were never visible to users. This is the first visual representation of the profile, creating a "wow moment" in the free screen that justifies the premium unlock.

---

## 2. Names Display in Teaser Headline (`lib/features/results/presentation/widgets/teaser_headline_card.dart`)

Added `personAName` and `personBName` as required parameters to `TeaserHeadlineCard`.

### What changed

- Added a `Row` above the headline text: `[PersonA]` — `×` — `[PersonB]`
- `×` separator in `AppColors.primaryAccent`, `titleMedium`, `w600`
- Name text in the same accent color
- Both names come from `draft.input.personAName` / `draft.input.personBName`

### Why

Names appeared only in the premium report. Adding them to the free screen makes the result feel immediately personal and increases motivation to unlock the full reading.

---

## 3. Core Dynamic Shown for Free (`lib/features/results/domain/current_scan_draft.dart` + factory + teaser screen)

Core Dynamic is now generated and displayed in the free teaser screen. Previously it was a locked item.

### Domain changes

- `CurrentScanDraft` — added nullable field `coreDynamic: PremiumInsightSection?`
  - Nullable for backward compatibility with saved History entries (no breaking change)
- `CurrentScanDraftFactory` — added `CoreDynamicGenerator` as required dependency
  - `create()` now calls `_coreDynamicGenerator.generate()` and stores the result in `coreDynamic`
- `insight_generation_providers.dart` — updated `currentScanDraftFactoryProvider` to pass `coreDynamicGenerator: ref.read(coreDynamicGeneratorProvider)` (provider already existed)

### Presentation changes (`teaser_result_screen.dart`)

- Added `_FreeDynamicCard` widget: shows a "Free insight" / "Kostenlos" badge + Core Dynamic title + body text
- Card only renders when `draft.coreDynamic != null`
- Positioned after the two `TeaserSummaryCard`s, before `LockedPremiumPreviewSection`

### Why

Giving users one real, substantive insight for free creates trust and demonstrates product value before the paywall. Core Dynamic is the highest-quality section and works best as a free hook.

---

## 4. Radar Chart Card in Teaser Screen (`lib/features/results/presentation/teaser_result_screen.dart`)

Added a `_SignalChartCard` that wraps `SignalRadarChart` inside the teaser result screen.

- Positioned after `TeaserHeadlineCard`, before the two summary cards
- Shows a localized label: "Signal Profile" (EN) / "Signal-Profil" (DE)
- Subtitle: "Your dynamic at a glance" / "Deine Dynamik auf einen Blick"
- Passes all 6 signal scores from `draft.signalProfile` to `SignalRadarChart`

---

## 5. Core Dynamic Removed from Locked Items (`lib/features/results/domain/locked_teaser_items_generator.dart`)

Since Core Dynamic is now shown for free, it must no longer appear as a locked teaser item.

- Removed the `_coreDynamicItem()` method entirely
- The locked item list now starts with `_relationshipSpecificItem` directly
- All other locked item behavior is unchanged

---

## 6. Paywall Screen Redesign (`lib/features/paywall/presentation/paywall_screen.dart`)

Complete redesign of the paywall screen layout. The billing logic and offer cards are unchanged.

### New layout (top to bottom)

1. **`_PaywallHeroSection`** — emotional headline
   - EN: `"You know what you feel. Now understand why."`
   - DE: `"Du weißt was du fühlst. Jetzt versteh warum."`
   - Below headline: names row `[PersonA] × [PersonB]` in `primaryAccent` (from `draft.input`)

2. **`_BlurredPreviewCard`** — blurred Core Dynamic preview
   - Shows first ~40 characters of `draft.coreDynamic?.body` readable
   - Rest covered by `BackdropFilter` + `ImageFilter.blur(sigmaX/Y: 6)` + gradient overlay
   - Labeled `"Core Dynamic — Preview"`
   - Only rendered when `draft.coreDynamic != null`

3. **`_UnlockBulletList`** — "What you unlock" / "Was du freischaltest"
   - 7 bullet items with icon + title + short description (no long text)
   - Items: Core Dynamic, Attraction & Glue, Friction, Hidden Imbalance, Timing Outlook, Guidance, Red / Green
   - Fully bilingual (DE/EN)
   - German item names: Kerndynamik, Anziehung & Bindung, Reibungspunkte, Verborgene Ungleichheit, Timing & Ausblick, Orientierung, Rot / Grün

4. Offer cards (unchanged)
5. CTA button + restore (unchanged; "Käufe wiederherstellen" spelling corrected)

### `_NoScanError`

Added a clean fallback card shown when no active scan draft exists (draft is null).

---

## 7. Test Files Updated for `CoreDynamicGenerator` Parameter (8 files)

Adding `coreDynamicGenerator` as a required parameter to `CurrentScanDraftFactory` broke all test files that instantiated it without this parameter.

### Files updated

- `test/features/results/domain/crush_signal_flow_test.dart`
- `test/features/results/domain/breakup_signal_flow_test.dart`
- `test/features/results/domain/situationship_signal_flow_test.dart`
- `test/features/results/domain/talking_stage_signal_flow_test.dart`
- `test/features/results/domain/relationship_signal_flow_test.dart`
- `test/features/results/domain/teaser_line_generator_output_test.dart`
- `test/features/results/domain/current_scan_draft_factory_test.dart`
- `test/features/results/domain/bilingual_output_validation_test.dart`

### Fix pattern applied to all

```dart
// Added import:
import 'package:love_insight_scanner/features/results/domain/premium_sections/core_dynamic_generator.dart';
// Changed const → final, added parameter:
final factory = CurrentScanDraftFactory(
  signalProfileGenerator: const SignalProfileGenerator(...),
  insightTeaserAssembler: const InsightTeaserAssembler(...),
  coreDynamicGenerator: const CoreDynamicGenerator(),
);
```

---

## 8. Regression Test Suite (`test/app_regression_test.dart` — NEW)

Added a comprehensive automated regression test suite covering all features added in this session and the core domain behavior. This file can be used in future sessions to catch regressions after any change.

### Test groups and coverage

**Group 1: `CurrentScanDraftFactory — coreDynamic`** (4 tests)
- All relationship types produce non-null `coreDynamic` with non-empty title and body
- `coreDynamic` body differs between relationship types
- DE and EN `coreDynamic` bodies are different (localization verified)
- Input names are correctly retained in the draft

**Group 2: `LockedTeaserItemsGenerator — core_dynamic entfernt`** (4 + N tests)
- No `core_dynamic` locked item for any `RelationshipType` value (one test per type)
- At least one locked item exists for every type
- Intense profile adds `guidance` item
- All locked items have non-empty title and previewText

**Group 3: `TeaserResultScreen — Namen und neue Elemente`** (8 widget tests)
- PersonA and PersonB names visible on screen
- `×` separator present
- `SignalRadarChart` widget rendered
- Free insight card shown when `coreDynamic != null`
- Free insight card hidden when `coreDynamic == null`
- Tension and potential lines visible
- No crash when draft is null (empty state)
- DE locale shows "Signal-Profil" / "Deine Dynamik auf einen Blick"
- EN locale shows "Signal Profile" / "Your dynamic at a glance"

**Group 4: `PaywallScreen — neues Design`** (8 widget tests)
- EN emotional headline visible
- DE emotional headline visible
- Person names visible on paywall
- "What you unlock" section with correct items (EN)
- "Was du freischaltest" section with correct items (DE)
- Blurred preview card labeled "Core Dynamic — Preview" visible
- No crash when draft is null — shows "No active scan found."
- DE restore label is "Käufe wiederherstellen" (not "Kaufe")

**Group 5: `CurrentScanDraftFactory — vollständige Drafts`** (4 tests)
- All signal profile scores in 0–100 range for every relationship type
- All teaser text fields non-empty for every relationship type
- Same input always produces same result (determinism)
- Different names don't crash (factory is stable)

**Group 6: `CoreDynamicGenerator`** (3 tests)
- Non-empty title and body for every relationship type
- DE and EN outputs differ
- High tension vs low tension produces different variant

### Test doubles

- `_TestDraftController` — Riverpod `CurrentScanDraftController` override returning a fixed draft
- `_NoopAnalytics` — `AnalyticsService` that swallows all events
- `_FakeBillingAdapter` — `BillingAdapter` returning two fixed products and `purchased` / `restored` results

### Run command

```
flutter test test/app_regression_test.dart
```

All 38 tests pass as of this session.

---

## 9. Verification Status at End of Session

- `flutter test test/app_regression_test.dart` → **38 tests passed**
- App running on Android Emulator (Pixel 7, Android 16 / API 36) without crash
- All previously existing tests remain compatible after the 8-file factory parameter fix
- `flutter analyze` — no errors (one unused `dart:ui` import info-level, non-blocking)

---

## Current `pubspec.yaml` version

`1.0.0+7` (unchanged from last release preparation — no version bump in this session)

---

## Files changed in this session

| Action | File |
|---|---|
| NEW | `lib/shared/widgets/signal_radar_chart.dart` |
| NEW | `test/app_regression_test.dart` |
| Changed | `lib/features/results/domain/current_scan_draft.dart` |
| Changed | `lib/features/results/domain/current_scan_draft_factory.dart` |
| Changed | `lib/features/results/domain/insight_generation_providers.dart` |
| Changed | `lib/features/results/domain/locked_teaser_items_generator.dart` |
| Changed | `lib/features/results/presentation/teaser_result_screen.dart` |
| Changed | `lib/features/results/presentation/widgets/teaser_headline_card.dart` |
| Changed | `lib/features/paywall/presentation/paywall_screen.dart` |
| Changed | `test/features/results/domain/crush_signal_flow_test.dart` |
| Changed | `test/features/results/domain/breakup_signal_flow_test.dart` |
| Changed | `test/features/results/domain/situationship_signal_flow_test.dart` |
| Changed | `test/features/results/domain/talking_stage_signal_flow_test.dart` |
| Changed | `test/features/results/domain/relationship_signal_flow_test.dart` |
| Changed | `test/features/results/domain/teaser_line_generator_output_test.dart` |
| Changed | `test/features/results/domain/current_scan_draft_factory_test.dart` |
| Changed | `test/features/results/domain/bilingual_output_validation_test.dart` |
