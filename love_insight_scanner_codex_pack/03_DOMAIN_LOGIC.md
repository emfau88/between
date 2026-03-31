# Domain Logic

## 1. Core promise
The app transforms a small amount of user input into a relationship reading that feels:
- personal
- emotionally sharp
- slightly mysterious
- conversion-worthy

## 2. Input fields
Required:
- person A name
- person B name

Optional:
- person A birthday
- person B birthday
- relationship type
- current concern

## 3. Relationship types
- talking stage
- situationship
- dating
- relationship
- breakup / ex
- crush
- undefined

## 4. Current concern options
- trust
- mixed signals
- future potential
- commitment
- emotional distance
- reunion
- red flags
- general

## 5. Derived signal system
Create an internal scoring model with 6 dimensions:
- attraction
- emotional alignment
- tension
- trust friction
- future pull
- imbalance

These do not need to be scientifically valid.
They need to be:
- deterministic
- believable
- varied
- constrained

## 6. Seed strategy
Build a stable seed from:
- normalized names
- birthdays if present
- relationship type
- concern
- generator version

Use seed to derive score ranges and content variants.

## 7. Output structure
### Teaser
Visible before paywall.
Contains:
- headline
- one tension line
- one potential line
- one locked hook

### Premium report
Sections:
1. Core dynamic
2. What pulls you together
3. What creates friction
4. Hidden imbalance
5. Timing / near-term energy
6. Guidance
7. Red flag / green flag summary

## 8. Tone rules
Must feel:
- specific
- emotionally literate
- cautionary
- intriguing

Must not feel:
- robotic
- repetitive
- horoscope-generic
- legally dangerous
- clinically diagnostic

## 9. Example teaser pattern
### DE
„Zwischen euch ist starke Anziehung da — aber auch eine Unruhe, die nicht ignoriert werden sollte.“

### EN
“There is strong attraction between you — but also a restlessness that should not be ignored.”

## 10. Premium unlock hook
### DE
„Die eigentliche Spannung liegt nicht in dem, was gesagt wird, sondern in dem, was einer von euch zurückhält.“

### EN
“The real tension is not in what is being said, but in what one of you is still holding back.”

## 11. Report generation strategy
Use a rule-based template engine first.
Do **not** start with full AI generation for MVP.
Reason:
- lower cost
- higher consistency
- faster QA
- easier localization

Possible approach:
- score bands
- copy fragments
- section combinators
- language-specific templates

AI can be added later for premium personalization expansion.

## 12. Save logic
SavedScan should contain:
- id
- timestamp
- locale
- input
- signalProfile
- teaser
- premiumUnlocked
- premiumReport if unlocked
- generatorVersion

## 13. Purchase logic
User can:
- unlock one report
- subscribe for unlimited premium scans

## 14. Re-engagement logic
Use saved history and gentle reminders:
- DE: „Du hast noch einen gesperrten Beziehungs-Insight.“
- EN: “You still have a locked relationship insight.”

## 15. What to postpone
- freeform chat
- voice readings
- live tarot
- user-to-user sharing
- birth chart visuals
