# Changelog Since Project Handover

Last updated: 2026-04-02  
Scope: all meaningful product, UX, copy, onboarding, packaging, and release-related changes made after the original handover documents in this folder were created.

This file is meant to complement the original handover docs with the latest implementation reality.  
Use this file together with:
- [README.md](/c:/Users/madde/flutter_projects/love insight scanner/docs/2026-04-01_project_handover/README.md)
- [04_APP_STRUCTURE.md](/c:/Users/madde/flutter_projects/love insight scanner/docs/2026-04-01_project_handover/04_APP_STRUCTURE.md)
- [09_MASTERPLAN_AND_NEXT_STEPS.md](/c:/Users/madde/flutter_projects/love insight scanner/docs/2026-04-01_project_handover/09_MASTERPLAN_AND_NEXT_STEPS.md)

## 1. High-level status change

Since the original handover, the project moved from a functional MVP with a basic scan/results/paywall structure to a more presentation-ready closed-test build with:
- a much more polished premium dark visual system
- chip-based scan input instead of dropdown-heavy selection
- a stronger teaser/paywall/premium narrative
- dynamic interactive locked teaser items
- onboarding auto-locale behavior
- Android package/signing preparation for Google Play closed testing

The app is still a Flutter MVP, but it is no longer in early structural prototyping. The current work is now mostly about:
- tightening UX consistency
- improving conversion-critical copy
- reducing QA/testing friction
- preparing the Android release path

## 2. Recent committed milestones

### `15ae7f3` — `Polish app visuals with premium dark theme`
Main changes:
- introduced the premium dark visual direction
- added Plus Jakarta Sans via `google_fonts`
- introduced a reusable dark theme with premium purple/rose accent system
- updated cards, app bars, buttons, and form styling
- added image-based background treatment initially
- wrapped major screens in the new visual language

Impact:
- moved the app from functional MVP styling to a coherent premium-looking UI baseline

### `55861ff` — `Adjust background overlays and back navigation`
Main changes:
- tuned per-screen overlay intensity
- added explicit fallback back buttons on critical screens
- improved route-safe back behavior to avoid dead-end navigation states

Impact:
- reduced visual noise and improved baseline navigation safety

### `201ae08` — `Refine painted background and glass surfaces`
Main changes:
- replaced the old image-led background handling with a cleaner code-based painted background system
- moved the background render behind the full screen including the app bar
- aligned app background colors and subtle card fill behavior

Impact:
- made the visual system more controllable, lighter, and more consistent across screens

### `41796f9` — `Redesign scan selectors with chip-based input`
Main changes:
- replaced dropdowns for concern and relationship type with tappable chip/pill UI
- replaced all setting-specific dropdown questions with chip groups
- added a reusable scan chip question pattern
- added a setting section label above conditional question groups

Impact:
- removed the biggest “form app” feeling in the scanner
- improved mobile readability and directness

### `82ca017` — `Refine scan question hierarchy and settings navigation`
Main changes:
- strengthened question-first hierarchy in the scan flow
- moved toward card-per-question presentation
- improved spacing and rhythm between question blocks
- added settings navigation refinement

Impact:
- scan flow reads more like a guided premium input ritual and less like raw data collection

### `54bbaa0` — `Make locked teaser items dynamic and interactive`
Main changes:
- added a domain model for locked teaser items
- extended `InsightTeaser` to include `lockedItems`
- made locked teaser items domain-generated instead of hardcoded UI labels
- rendered locked items dynamically in the teaser screen
- added per-item bottom sheet previews
- kept teaser -> paywall -> unlock flow intact

Impact:
- locked section is now extensible and interactive
- future locked item types can be added without hardcoded UI logic

### `fad2d09` — `Refine onboarding flow and teaser lock hooks`
Main changes:
- disclaimer acceptance now auto-detects device locale and completes onboarding
- language screen is no longer part of the mandatory onboarding sequence
- onboarding gate was simplified to consent/completion behavior
- disclaimer checkbox styling was made more visible
- all locked hook strings were rewritten to remove explicit “locked/gated” system phrasing and sound more like incomplete insights

Impact:
- onboarding is shorter and more product-like
- teaser gating feels more immersive and less mechanical

## 3. Current code state beyond the original handover docs

These points matter for any new contributor reading the original handover docs because they are newer than the baseline documentation.

### 3.1 App name / brand
Current visible app name:
- `between`

This has already replaced the older visible name `Love Insight Scanner` in localization-based UI surfaces.

### 3.2 Scan flow ordering and copy
Current scan flow order in `scan_input_screen.dart`:
1. Intro text
2. Name fields
3. Current concern
4. Relationship type
5. Conditional setting-specific questions
6. Your birthday (optional)
7. Other birthday (optional)
8. Submit button

Current scan copy status:
- significantly improved over the original MVP
- concern, relationship-type, crush, talking stage, situationship, breakup, and relationship copy has been updated toward more human phrasing
- there are still some German strings that remain semantically awkward and are candidates for further cleanup

### 3.3 Onboarding behavior
Current intended behavior:
- first launch shows onboarding intro and disclaimer
- after disclaimer acceptance:
  - device locale is checked
  - German device => German app locale
  - any other locale => English app locale
  - onboarding completion is saved
  - app goes directly to home

Current persisted onboarding/state keys:
- `settings.disclaimer.accepted`
- `settings.disclaimer.accepted_at`
- `settings.disclaimer.version`
- `settings.onboarding.completed`
- `settings.locale.language_code`

Important:
- `language_screen.dart` still exists in the project and still exists as a route
- it is no longer the intended first-launch onboarding step
- manual language override is currently handled from settings

### 3.4 Language behavior
Current locale resolution:
- first tries saved locale from settings storage
- if none exists:
  - `de` => German
  - `en` => English
  - everything else => English

This means the app currently supports:
- automatic first-run device-based locale
- persisted manual override from settings

### 3.5 Locked teaser behavior
Current locked teaser architecture:
- `InsightTeaser.lockedHook` is domain-generated
- `InsightTeaser.lockedItems` is now structured domain data
- teaser screen renders any number of locked items
- tapping a locked item opens a bottom sheet preview
- bottom sheet CTA routes into the existing paywall

Important constraint for future work:
- do not reintroduce hardcoded locked teaser item counts or item-index semantics

### 3.6 Visual system
Current visual direction:
- premium dark
- custom-painted corner glow background
- subtle glass surfaces
- Plus Jakarta Sans typography
- purple CTA / accent system

Current scan UI component language:
- name fields are still structurally different from chip question cards
- chip question blocks are card-based
- date fields are card-based but use a different internal content pattern

This means the app is coherent, but not fully unified yet at the scan-screen component level.

## 4. Android / release preparation changes

These changes are operationally important for anyone taking over release work.

### Package and bundle identifiers
Current package/bundle identifier:
- `com.energycrafted.between`

This has been applied to:
- Android application ID / namespace
- Android main activity package
- iOS bundle identifier

### Version
Current app version in `pubspec.yaml`:
- `1.0.0+3`

### Android signing
Release signing setup has already been prepared locally for Play Console upload:
- upload keystore configured
- `key.properties` integration added
- release app bundle build path confirmed

Important:
- signing files are intentionally local/sensitive and not something a new contributor should assume is committed
- if another developer takes over release responsibility, verify access to the keystore and signing credentials

### Play Console readiness
A signed Android release app bundle has already been produced during setup work.  
The project has been prepared specifically with a closed testing track in mind, not full production optimization.

## 5. Copy and conversion changes since handover

### Teaser / paywall area
Recent conversion-oriented copy work included:
- stronger teaser tone
- stronger locked preview item titles and previews
- stronger paywall trigger lines
- removal of developer/placeholder language
- removal of “Gesperrt bleibt ...” framing in locked hooks in favor of cliffhanger-style insight copy

### Home / onboarding / scan copy
Recent copy work also included:
- app name update to `between`
- more emotionally direct onboarding hero/body
- improved home and scan CTA direction
- stronger chip option labels in the scan flow

Important:
- not every German string is perfect yet
- there are still a few awkward options that deserve one more cleanup pass before broader user testing

## 6. Known current gaps / inconsistencies

These are not all blockers, but they are real and should be understood by the next contributor.

### Onboarding reset/debug
- there is currently no clean UI-level dev reset for onboarding
- testing onboarding repeatedly still requires manual preference clearing or equivalent external reset

### Scan layout consistency
- scan answer blocks are visually stronger and more coherent than before
- however, setup fields, chip cards, and date cards are not yet fully aligned as one system

### Language screen role
- `language_screen.dart` still exists and is routable
- it is no longer part of the actual onboarding path
- this is okay technically, but conceptually now half-active / half-legacy

### Copy precision
- some scan answer options in German still sound slightly awkward or semantically fuzzy
- the most obvious example is concern/trust phrasing around “Ich weiss nicht, ob ich dem vertrauen kann”

### Test suite drift
- there have been periods where some widget tests lagged behind the current UI/copy structure
- contributors should not assume every old widget test still reflects the latest UX decisions without review

## 7. Recommended handover notes for the next developer

If a new developer continues from here, they should assume:
- the current product direction is correct
- the next work is mostly polish, QA support, and consistency
- the core results/paywall/history architecture is already in place
- the scan flow should not be refactored back toward generic form UI
- onboarding and locale behavior should not be reworked broadly unless there is a strong product reason

They should verify before changing anything:
- whether the issue is truly still present in code
- whether a recent change already solved it partially
- whether the requested fix belongs in:
  - storage/repository
  - provider/controller
  - router
  - presentation only

## 8. Suggested immediate next tasks from the current state

Most urgent:
- add a clean dev/test onboarding reset path
- fix remaining ambiguous German scan option wording
- unify scan field/card presentation where it is still visually inconsistent

Soon after:
- decide whether `language_screen.dart` should remain a visible manual route or be treated as legacy/settings-only
- do a final closed-test readiness pass:
  - app icon
  - privacy policy hosting
  - store assets
  - final copy QA

Later:
- further conversion tuning of teaser/paywall copy
- history UX refinement
- broader test cleanup if outdated widget tests still exist
- regenerate the Windows `.ico` from the new icon artwork if Windows packaging matters for the next release

## 9. Important note about source of truth

This changelog reflects the latest known implementation state after the original handover docs were created.

For technical truth, always prefer:
1. current code in `lib/`
2. latest commits after the handover
3. this changelog
4. the original handover docs

If any old handover statement conflicts with the current codebase, the current codebase wins.

## 10. Additional changes after the latest documented milestone

These points are newer than the previously documented committed milestones above and reflect the current codebase state in the working tree.

### 10.1 Result generation architecture
Main changes:
- introduced a dedicated text system under `lib/features/results/domain/text/`
- added explicit `AppLanguage` handling for deterministic bilingual output selection
- added a shared `SubPattern` layer used by both teaser and premium generation
- centralized result-copy pools in `deterministic_template_library.dart`
- added helpers for safer interpretation and target-label handling

Impact:
- teaser and premium generation now follow one deterministic bilingual template architecture
- result behavior is easier to audit and harder to accidentally drift into ad hoc copy logic

### 10.2 Premium and teaser text system refinement
Main changes:
- premium reports were first refactored to branch by relationship type instead of relying on one global phrasing layer
- locked teaser items were rewritten toward more concrete missing-truth statements
- contradiction-based premium guidance remained in place as the current direction
- degraded teaser/premium sections were then partially rolled back toward stronger GOLD phrasing patterns
- restored sections include:
  - teaser tension
  - teaser potential
  - premium core dynamic
  - premium psychological insight
  - premium behavioral pattern
  - premium summary

Impact:
- the app now keeps the newer architecture while recovering stronger actor/behavior/mechanism/consequence phrasing in the weakened sections
- crush, situationship, breakup, and relationship outputs are more distinct than in the first deterministic refactor pass

### 10.3 Additional targeted output fixes
Main changes:
- crush and breakup/ex no longer share the same teaser headline
- breakup/ex premium section 3 was separated from section 2 so both sections no longer repeat the same inner replay claim
- teaser locked hooks were intentionally kept on the newer, improved direction

Impact:
- first-glance relationship-type identity is clearer
- breakup/ex premium reports now have less redundancy inside the report itself

### 10.4 Validation and tests
Main changes:
- added bilingual output validation tests for multiple relationship types
- updated teaser and premium domain tests to the newer deterministic output system
- repaired test drift after content rollback and follow-up copy corrections
- reran `flutter analyze` and full `flutter test` successfully after the latest content work

Impact:
- current result behavior is now covered more directly by automated checks
- future contributors have a clearer baseline for what counts as intended output

### 10.5 App icon and packaging state
Main changes:
- created a new deterministic icon asset at `assets/images/icon-v2.png`
- updated `assets/images/icon.png` to the new icon artwork
- replaced launcher/icon assets for:
  - Android
  - iOS
  - macOS
  - Web
- increased app build version in `pubspec.yaml` from `1.0.0+2` to `1.0.0+3`

Current limitation:
- Windows `windows/runner/resources/app_icon.ico` has not yet been regenerated from the new artwork

Impact:
- the next Play Store upload can use the newer app icon and incremented build number
- Windows icon parity is the remaining packaging-side cleanup item

## 11. Additional changes after this changelog's previous update

This section captures everything that happened after the changelog itself was last updated in commit `7eb13db` on `2026-04-02`.

These items are newer than section 10 and reflect the current implementation reality as of `2026-04-04`.

### 11.1 Locked teaser preview and paywall presentation polish
Main changes:
- refined the locked premium preview card UI again after the earlier teaser/paywall work
- improved spacing, card rhythm, and interaction polish in the locked preview section
- fixed layout issues and animation stability problems in the teaser preview card flow
- adjusted teaser/paywall-facing copy in both localization files and generated localization outputs

Relevant areas:
- `lib/features/results/presentation/widgets/locked_premium_preview_section.dart`
- `lib/app/l10n/arb/app_de.arb`
- `lib/app/l10n/arb/app_en.arb`
- generated localization files under `lib/app/l10n/generated/`

Impact:
- teaser preview interactions are more stable and visually cleaner
- the teaser-to-paywall transition feels less brittle and more intentional
- copy in preview/paywall-adjacent surfaces is more conversion-oriented and less placeholder-like

### 11.2 Further German copy cleanup and release increment
Main changes:
- performed another German wording cleanup pass across UI localization and results-related strings
- refined copy in locked teaser items and deterministic text pools
- aligned teaser result presentation copy with the updated wording direction
- increased the release version again at that stage

Relevant areas:
- `lib/app/l10n/arb/app_de.arb`
- `lib/app/l10n/generated/app_localizations_de.dart`
- `lib/features/results/domain/locked_teaser_items_generator.dart`
- `lib/features/results/domain/text/deterministic_template_library.dart`
- `lib/features/results/presentation/teaser_result_screen.dart`
- `lib/features/results/presentation/widgets/teaser_headline_card.dart`

Impact:
- German output became more coherent and less awkward
- the project continued moving from raw MVP phrasing toward cleaner product copy

### 11.3 Subpattern detector rewrite
Main changes:
- replaced the earlier subpattern detector behavior with more explicit relationship-type-specific decision logic
- expanded detection logic for:
  - crush
  - talking stage / dating
  - situationship
  - breakup / ex
  - relationship
- made the mapping between scan inputs and subpatterns much easier to inspect in one place

Relevant area:
- `lib/features/results/domain/text/sub_pattern_detector.dart`

Impact:
- subpattern assignment is now clearer and more deliberate
- result generation is easier to reason about because pattern selection is less implicit
- future adjustments to relationship-type-specific output logic are easier to localize in code

### 11.4 Encoding and UTF-8 correction work
Main changes:
- multiple follow-up commits focused on repairing text encoding problems in German template content
- corrected malformed UTF/encoding artifacts in deterministic template content and related guidance text
- additional cleanup touched pricing/paywall-related content and some German localized copy

Relevant areas:
- `lib/features/results/domain/text/deterministic_template_library.dart`
- `lib/features/results/domain/premium_sections/guidance_summary_generator.dart`
- `lib/app/l10n/arb/app_de.arb`
- `lib/app/l10n/generated/app_localizations_de.dart`
- `lib/core/config/pricing_config.dart`
- `lib/features/paywall/domain/paywall_offer.dart`
- `lib/features/paywall/presentation/paywall_offers_provider.dart`
- `lib/features/paywall/presentation/paywall_screen.dart`

Impact:
- text rendering became more reliable across German output surfaces
- the codebase is less likely to regress into mixed-encoding content during further copy edits

### 11.5 Expanded subpatterns, template coverage, and validation
Main changes:
- expanded the supported `SubPattern` set further beyond the earlier handover baseline
- significantly increased template coverage in `deterministic_template_library.dart`
- introduced a validator that checks pattern/language/template presence and minimum variant counts
- updated detector logic and coverage to match the larger subpattern/template surface

Relevant areas:
- `lib/features/results/domain/text/sub_pattern.dart`
- `lib/features/results/domain/text/deterministic_template_library.dart`
- `lib/features/results/domain/text/sub_pattern_detector.dart`
- `lib/features/results/domain/signal_profile_validator.dart`

Impact:
- output coverage became more complete and auditable
- missing-template drift is easier to detect proactively
- the results system gained a stronger internal consistency check layer

### 11.6 Template system migration from Dart constants to JSON assets
This is the biggest architectural change since the previous changelog update.

Main changes:
- moved the main bilingual result-copy corpus out of one giant Dart constant library into asset-backed JSON files:
  - `assets/templates_de.json`
  - `assets/templates_en.json`
- registered both template files in `pubspec.yaml` as Flutter assets
- added a repository-based loading layer:
  - `lib/features/results/domain/text/template_repository.dart`
  - `lib/features/results/domain/text/template_keys.dart`
- converted `deterministic_template_library.dart` into a legacy compatibility/delegation layer instead of the primary storage location
- introduced explicit key-based access for:
  - teaser headlines
  - crush teaser headlines
  - breakup teaser headlines
  - teaser tension
  - teaser potential
  - teaser locked hook
  - core dynamic
  - attraction
  - friction
  - imbalance
  - timing
  - contradiction
  - guidance
  - summary

Impact:
- the text system is no longer tied to one very large source file
- bilingual content is easier to externalize, inspect, diff, and validate
- future editing workflows for large text pools are much cleaner than editing giant inline Dart maps
- the old library API can still be used by the rest of the codebase during migration because it now delegates to the repository

### 11.7 Generator migration to the repository-backed template system
Main changes:
- updated teaser generators and premium section generators to read through the compatibility layer backed by `TemplateRepository`
- preserved the existing section responsibilities while switching content access away from raw static maps
- updated or replaced generator content in:
  - `core_dynamic_generator.dart`
  - `attraction_glue_generator.dart`
  - `friction_generator.dart`
  - `hidden_imbalance_generator.dart`
  - `timing_outlook_generator.dart`
  - `contradiction_generator.dart`
  - `guidance_summary_generator.dart`
  - `teaser_line_generators.dart`
  - `insight_teaser_assembler.dart`
- corrected follow-up issues in:
  - import paths for scanner-domain types
  - `signal_profile_validator.dart`
  - compatibility API surface in `deterministic_template_library.dart`

Relevant areas:
- `lib/features/results/domain/premium_sections/`
- `lib/features/results/domain/teaser_line_generators.dart`
- `lib/features/results/domain/insight_teaser_assembler.dart`
- `lib/features/results/domain/signal_profile_validator.dart`
- `lib/features/results/domain/text/deterministic_template_library.dart`

Impact:
- premium and teaser generation now sit on top of the new repository-backed text source
- the migration kept the higher-level generation architecture intact while changing the storage source underneath
- this reduces future pressure to keep expanding one monolithic template Dart file

### 11.8 App startup now preloads template assets
Main changes:
- updated `lib/main.dart` so template assets are loaded before app startup via:
  - `await TemplateRepository.instance.load();`
- kept existing shared preferences bootstrapping intact

Impact:
- the result generation system can safely rely on template assets being available at runtime
- template loading errors are surfaced earlier in app startup instead of at first result-generation use

### 11.9 Current signal/teaser output verification
Main changes:
- verified the current teaser pipeline end-to-end for a concrete situationship input case after the migration:
  - `relationshipType: situationship`
  - `situationshipClarity: neverSpoken`
  - `commitmentAvoidance: themMore`
  - `emotionalBalance: iInvestMore`
- confirmed the teaser output is being generated from the new repository-backed system and still resolves correctly

Observed German teaser output at verification time:
- headline: `Etwas hält diese Verbindung offen, ohne sie klar zu machen.`
- tensionLine: `Zwischen euch ist Nähe da, aber niemand sagt klar, was sie bedeuten soll. Genau dadurch kann es sich echt anfühlen, ohne irgendwohin zu führen. Du bleibst in etwas drin, das nie ganz bei dir ankommt.`
- potentialLine: `Das Potenzial ist da, aber es wartet auf einen Moment der Benennung. Sobald einer von euch ausspricht was längst zwischen euch steht, verändert sich die Lage — in die eine oder die andere Richtung.`
- lockedHook: `Für wen das Offenlassen hier gerade funktioniert — und wer den Preis dafür zahlt.`

Impact:
- this gives the next contributor a concrete known-good reference output after the template migration

### 11.10 Paywall unlock flow now routes directly to premium report
Main changes:
- updated the paywall unlock behavior so successful unlock attempts route directly into the premium report route
- integrated `go_router` usage in the paywall screen for this flow
- current behavior intentionally catches unlock/billing errors temporarily and still continues to the report because billing is not yet fully implemented
- resolved route naming against the existing router enum:
  - correct route name is `AppRoute.premiumReport`

Relevant area:
- `lib/features/paywall/presentation/paywall_screen.dart`

Impact:
- current UX no longer stops at the paywall after unlock intent
- routing behavior is now aligned with the existing router source of truth

Important limitation:
- this is currently a pragmatic temporary unlock/report continuation path, not final billing logic
- once real billing is implemented, this flow should be revisited so entitlement state and navigation are handled intentionally rather than permissively

### 11.11 Current app version and release state
Main changes:
- `pubspec.yaml` was incremented again and is now:
  - `1.0.0+6`
- this is newer than the version documented earlier in this changelog

Impact:
- the changelog's earlier release notes are now outdated if read in isolation
- the current source tree should be treated as the release-version source of truth

### 11.12 Current validation status
At the current documented state:
- `flutter analyze` has been rerun successfully after the repository migration, router corrections, paywall routing update, and startup preload change
- latest known status:
  - `No issues found!`

Impact:
- the current working implementation is analyzer-clean after the latest migration and routing fixes

## 12. Updated source-of-truth note

Because the project has continued evolving after this changelog was first introduced, contributors should now treat the following as the most reliable order of truth:

1. current code in `lib/`, `assets/`, and platform folders
2. uncommitted workspace changes if actively being prepared for release
3. latest commits after `7eb13db`
4. this changelog
5. older handover docs

Especially important now:
- route names should be verified in `lib/app/router/app_router.dart` before using them
- text source of truth is no longer only the Dart template library; it now also includes:
  - `assets/templates_de.json`
  - `assets/templates_en.json`
- release version should always be checked in `pubspec.yaml`, not inferred from older documentation
