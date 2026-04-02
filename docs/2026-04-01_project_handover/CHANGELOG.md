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
