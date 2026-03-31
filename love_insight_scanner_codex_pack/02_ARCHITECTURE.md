# Technical Architecture

## 1. Stack
Recommended:
- Flutter
- Dart
- Riverpod
- go_router
- SharedPreferences or Hive/Isar for local persistence
- intl / ARB-based localization

## 2. Architecture style
Feature-first, layered, modular.

## 3. Folder structure
```text
lib/
  app/
    app.dart
    router/
      app_router.dart
    theme/
      app_theme.dart
      colors.dart
      spacing.dart
      typography.dart
    l10n/
      app_localizations.dart
      arb/
  core/
    analytics/
      analytics_service.dart
      analytics_events.dart
    config/
      feature_flags.dart
      pricing_config.dart
      remote_defaults.dart
    errors/
      app_failures.dart
    seed/
      seed_builder.dart
    utils/
      date_utils.dart
      string_utils.dart
  features/
    onboarding/
      presentation/
      domain/
      data/
    scanner/
      presentation/
      domain/
      data/
    results/
      presentation/
      domain/
      data/
    paywall/
      presentation/
      domain/
      data/
    history/
      presentation/
      domain/
      data/
    settings/
      presentation/
      domain/
      data/
  shared/
    widgets/
      app_scaffold.dart
      primary_button.dart
      secondary_button.dart
      app_card.dart
      loading_state.dart
      empty_state.dart
```

## 4. Module boundaries
### onboarding
Captures language preference, disclaimer acceptance, optional first-run preference.

### scanner
Owns input form for:
- person A name
- person B name
- optional birthdays
- relationship type
- current concern

### results
Owns:
- signal scoring
- teaser generation
- premium section generation
- save report

### paywall
Owns:
- pricing display
- entitlement checks
- unlock flow
- experiments

### history
Owns:
- saved scans
- premium state markers
- resurface previous results

### settings
Owns:
- language
- disclaimer
- restore purchases
- support / legal

## 5. Domain models
Recommended core models:
- `ScanInput`
- `RelationshipContext`
- `SignalProfile`
- `InsightTeaser`
- `PremiumInsightReport`
- `SavedScan`
- `PaywallOffer`
- `EntitlementState`

## 6. Example model responsibilities
### ScanInput
Raw user input only.

### SignalProfile
Derived internal scores, for example:
- intensityScore
- frictionScore
- trustScore
- longingScore
- stabilityScore
- timingScore

### InsightTeaser
Short emotionally sharp preview shown before paywall.

### PremiumInsightReport
Structured full report with sections.

## 7. State management
Use Riverpod providers:
- input form state provider
- report generator provider
- entitlement provider
- history provider
- locale provider
- pricing provider

Avoid:
- giant notifier classes
- side effects in widgets
- directly mutating maps

## 8. Persistence
MVP local persistence:
- accepted disclaimer
- chosen locale
- saved scans
- unlock state
- pricing experiment bucket if needed

## 9. Deterministic generation
Every result should be reproducible from:
- sanitized input
- selected concern
- stable seed
- current content rules version

This avoids “same input, different result” chaos.

## 10. Anti-god-file rules
- widgets under 250–300 LOC
- domain generators split by function
- each report section generator in its own file if needed
- no giant `home_screen.dart`
- no giant `report_generator.dart` with 1000 lines

## 11. Testing expectations
- unit tests for seed/scoring/generation
- widget tests for key screens
- smoke tests for locale switching and paywall trigger
