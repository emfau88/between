# Guardrails

## 1. Product guardrails
1. Do not build a fake “full astrology suite” in MVP.
2. Do not add social features early.
3. Do not add profile systems, avatars, badges, communities, journals, or feeds in phase 1.
4. Do not let decorative spirituality overwhelm conversion clarity.
5. The app must always answer one question:
   - DE: “Was sagt diese Verbindung über uns?”
   - EN: “What does this connection say about us?”

## 2. Monetization guardrails
1. Premium value must appear **after** emotional tension is created.
2. Never show paywall before user sees meaningful teaser output.
3. Avoid low-value subscriptions with no repeat utility.
4. Single-report purchase and subscription must both exist.
5. Pricing must be testable and configurable.

## 3. UX guardrails
1. No clutter.
2. One primary CTA per screen.
3. No infinite settings.
4. Scannable output, not huge text walls.
5. Results must feel emotionally specific, not procedurally random.

## 4. Engineering guardrails
1. Follow Lego principle: small modules, clear boundaries, replaceable parts.
2. No god files.
3. No business logic inside widget trees.
4. No hardcoded bilingual strings scattered across widgets.
5. Every feature must have:
   - UI layer
   - domain layer
   - persistence layer if needed
6. Keep files small and focused.
7. Prefer pure functions for score/report generation.
8. Use typed models, not dynamic maps everywhere.
9. Keep feature flags available for paywall experiments.
10. Every critical change gets a manual test checklist.

## 5. Architecture guardrails
1. Offline-first MVP.
2. Local storage only for MVP.
3. Make language handling first-class, not bolted on later.
4. Report generation pipeline must be deterministic from input seed.
5. Separate:
   - raw user input
   - derived signal scores
   - teaser output
   - premium output

## 6. Compliance / risk guardrails
1. Do **not** present the app as medical, psychological, or legal advice.
2. Avoid direct claims like:
   - “This person will cheat on you.”
   - “Your partner is definitely lying.”
3. Use language like:
   - DE: “Die Dynamik wirkt angespannt”
   - EN: “The dynamic appears strained”
4. Include clear disclaimer:
   - entertainment / self-reflection / guidance
5. Avoid exploitative copy around self-harm, abuse certainty, pregnancy certainty, or mental diagnosis.
6. Relationship warning language must be suggestive, not definitive.

## 7. Codex execution guardrails
1. Codex may only work in small steps.
2. One task = one narrowly scoped outcome.
3. Run format + analyze + tests frequently.
4. Every 10 tasks: mini audit checkpoint.
5. Every milestone: smoke test.
6. Do not refactor and add features in the same task unless necessary.
7. If architecture drift starts, stop and correct before continuing.
