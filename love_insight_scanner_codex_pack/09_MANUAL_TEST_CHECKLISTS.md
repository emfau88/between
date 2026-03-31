# Manual Test Checklists

## A. Startup / onboarding
- App launches without crash
- Disclaimer shown on first launch
- Consent required
- Language can be selected
- Restart preserves accepted consent
- Restart preserves chosen language

## B. Scanner input
- Names required
- Optional birthdays accepted
- Relationship type selectable
- Concern selectable
- DE and EN text fit UI
- Keyboard flow reasonable

## C. Teaser generation
- Result appears after valid input
- Same exact input gives same teaser
- Teaser is not empty
- Teaser has no mixed language
- Teaser feels emotionally coherent

## D. Paywall
- Paywall only appears after teaser
- Single unlock visible
- Subscription visible
- Restore visible
- Copy localized
- Back navigation safe

## E. Premium report
- Unlock leads to full report
- All sections populated
- No duplicate weird lines
- Warning language not overly definitive
- Guidance section present

## F. History
- New unlocked report saved
- History card displays names + date
- Can reopen saved report
- Locale rendering preserved correctly

## G. Regression checks after each milestone
- onboarding still works
- locale switching still works
- scan flow still works
- no router dead ends
- no obvious overflow in German text
