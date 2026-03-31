# Codex Operating Instructions

## Mission
Build the MVP of Love Insight Scanner safely, modularly, and without architecture collapse.

## Core mode
- Small-step execution only
- Audit-first when entering risky areas
- Lego principle
- No god files
- No giant speculative rewrites

## Mandatory operating rules
1. Never batch too many unrelated changes.
2. One task should produce one clear outcome.
3. Before coding, confirm the target file set is minimal.
4. After every meaningful task:
   - run format
   - run analyze
   - run relevant tests
5. After every 10 tasks:
   - perform mini architecture audit
   - list touched files
   - identify drift risks
6. If drift appears:
   - stop feature work
   - stabilize architecture first

## Required quality bar
- clear naming
- typed models
- thin widgets
- logic in services/use-cases
- localized strings only through l10n
- no mixed DE/EN literals in widgets
- deterministic generation

## Forbidden behavior
- creating giant all-purpose utility files
- putting business logic into button callbacks
- hardcoding pricing text in random widgets
- massive screen files with mixed layout + state + domain logic
- adding unrequested features “because it might be useful”

## Output expectation after each task
Codex should report:
1. what changed
2. files touched
3. why this was the minimal safe step
4. what must be manually tested now
5. what the next task is

## Audit trigger zones
If touching any of these, force mini-audit first:
- localization setup
- router
- persistence model changes
- report generator
- paywall/entitlement logic
- history storage
- app startup flow

## Suggested command discipline
- `dart format .`
- `flutter analyze`
- `flutter test`

If repo becomes too large later, scope format/test runs to changed areas where appropriate.

## Final instruction
Do not try to impress with speed.
Impress with clean iteration and zero architectural stupidity.
