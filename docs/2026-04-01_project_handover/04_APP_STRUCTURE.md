# App Structure

## Main Screens
- Onboarding intro
- Disclaimer
- Language selection
- Home
- Scan input
- Teaser result
- Paywall
- Premium report
- Settings
- Legal

## Purpose Of Each Screen
### Onboarding intro
Introduces the app promise and frames the product.

### Disclaimer
Sets trust/legal boundary before access.

### Language
Selects DE or EN before main use.

### Home
Primary entry point after onboarding; starts new scan and previews recent history.

### Scan input
Collects names, optional birthdays, concern, relationship type, and setting-specific questions.

### Teaser result
Shows immediate free output:
- headline
- tension line
- potential line
- locked preview

### Paywall
Converts from teaser into premium unlock.

### Premium report
Displays deeper paid output sections.

### Settings / Legal
Utility and trust support screens.

## Key UI Components
- `AppScaffold`: shared shell and background handling
- Home cards: welcome, new scan CTA, recent history preview
- Scan question components: chip-based selectors and question blocks
- Result cards: teaser headline, teaser summaries, locked preview
- Paywall components: hero, offer cards, restore entry
- Premium report cards: section-based reading display

## Data Flow
### Input
`ScanInput`
- names
- optional birthdays
- relationship type
- current concern
- setting-specific answers

### Processing
`CurrentScanDraftFactory`
- creates a `SignalProfile`
- applies relationship-type-specific band mappings
- assembles teaser output

### Output
`CurrentScanDraft`
- input
- signal profile
- teaser
- generator version

### Premium unlock flow
- current draft is converted into a `SavedScan`
- premium report is assembled
- saved to history
- loaded into current premium screen state

### Persistence
`SavedScan`
- stores input
- signal profile
- teaser
- premium unlock state
- premium report
- generator version

## Where Logic Lives vs UI
Logic:
- `lib/features/results/domain/*`
- mapping, profile generation, teaser assembly, premium report assembly

UI:
- `lib/features/*/presentation/*`
- screens, cards, chip inputs, navigation entry points

Persistence:
- `lib/features/history/*`

Monetization shell:
- `lib/features/paywall/*`
- offer definitions and selection state
- actual real billing sophistication is still limited / TO BE DEFINED
