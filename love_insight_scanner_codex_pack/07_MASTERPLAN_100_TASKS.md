# Masterplan — First 100 Tasks for Codex

## How to use
- Execute in order
- Keep commits small
- After each 10-task block: audit + smoke test
- Stop if architecture drift appears

---

## Block 1 — Project foundation (1–10)
1. Create Flutter project scaffold.
2. Add core dependencies: Riverpod, go_router, intl, local storage.
3. Create base folder structure from architecture doc.
4. Add app theme files and empty theme tokens.
5. Add localization setup with DE/EN support.
6. Create ARB files with minimal bootstrap strings.
7. Wire locale provider and app-level locale switching.
8. Create app router with placeholder routes.
9. Add shared scaffold and primary button widgets.
10. Run format, analyze, fix all baseline issues.

### Manual test
- App boots
- DE/EN switching works
- No routing crash

---

## Block 2 — Guardrail scaffolding (11–20)
11. Add lint strategy / analysis options.
12. Add file size comment policy / architecture note in repo docs.
13. Create feature flag config for pricing and experiments.
14. Create analytics event enum placeholders.
15. Create app disclaimer model/storage.
16. Create locale preference storage.
17. Create settings repository abstraction.
18. Add startup flow decision logic (consent accepted or not).
19. Create placeholder legal/settings screens.
20. Run format, analyze, smoke test startup flow.

### Manual test
- First launch shows consent
- Relaunch remembers consent
- Language selection persists

---

## Block 3 — Onboarding flow (21–30)
21. Build intro screen.
22. Build disclaimer/consent screen.
23. Build language choice screen.
24. Wire onboarding state flow.
25. Add bilingual copy for onboarding.
26. Add continue button states and validation.
27. Add route guards for onboarding completion.
28. Add basic analytics events for onboarding.
29. Polish spacing/layout for DE and EN text lengths.
30. Run format, analyze, widget tests for onboarding basics.

### Manual test
- Full onboarding works in both languages
- Consent blocks main app until accepted

---

## Block 4 — Home skeleton (31–40)
31. Create home screen scaffold.
32. Add primary CTA card for new scan.
33. Add recent report preview placeholder.
34. Add empty state for no history.
35. Add top app bar / settings entry.
36. Add localized home copy.
37. Add navigation to scan flow.
38. Add stub recent-history provider.
39. Add loading/empty/error view states.
40. Run format, analyze, smoke test navigation.

### Manual test
- Home shows correctly in DE/EN
- CTA opens scan screen

---

## Block 5 — Scanner input domain (41–50)
41. Create `ScanInput` model.
42. Create enums for relationship type and concern.
43. Create input sanitization helpers.
44. Create scanner form state provider.
45. Create scanner repository abstraction if needed.
46. Create validation rules for required fields.
47. Implement scan form UI fields.
48. Implement relationship type selector.
49. Implement concern selector.
50. Run format, analyze, widget test input validation.

### Manual test
- Required fields enforced
- Optional fields work
- DE/EN labels fit layout

---

## Block 6 — Deterministic seed and scoring (51–60)
51. Create seed builder utility.
52. Add normalized input-to-seed pipeline.
53. Create `SignalProfile` model.
54. Implement score band generation for 6 signal dimensions.
55. Add unit tests for deterministic scoring.
56. Ensure same input gives same output.
57. Ensure small input changes can vary output within constraints.
58. Add versioning field for generator version.
59. Add guardrails for score ranges and impossible combinations.
60. Run format, analyze, all unit tests.

### Manual test
- Repeated scans with same input produce same internal profile

---

## Block 7 — Teaser generation (61–70)
61. Create `InsightTeaser` model.
62. Build template banks for DE teaser headlines.
63. Build template banks for EN teaser headlines.
64. Build tension line generators.
65. Build potential line generators.
66. Build locked-hook line generators.
67. Create teaser assembly service.
68. Add unit tests for output presence and locale correctness.
69. Connect generator to scan flow submit action.
70. Run format, analyze, smoke test teaser creation.

### Manual test
- Teaser looks personal
- No missing strings
- No language mixing

---

## Block 8 — Teaser result screen + paywall entry (71–80)
71. Build teaser result screen layout.
72. Add headline card.
73. Add summary cards.
74. Add locked premium preview section.
75. Add primary unlock CTA.
76. Add route to paywall screen.
77. Add analytics events for teaser viewed / unlock tapped.
78. Add save temporary scan draft in memory/local state.
79. Polish result design and hierarchy.
80. Run format, analyze, widget test main teaser states.

### Manual test
- Teaser result renders in DE/EN
- Unlock CTA opens paywall

---

## Block 9 — Paywall system (81–90)
81. Create `PaywallOffer` model.
82. Create static pricing config for MVP.
83. Build paywall screen.
84. Add single unlock option UI.
85. Add subscription option UI.
86. Add recommended plan indicator.
87. Add restore purchases entry point placeholder.
88. Add entitlement provider abstraction.
89. Add fake/storekit/billing adapter interface.
90. Run format, analyze, smoke test paywall interactions.

### Manual test
- Paywall displays correct localized copy
- Plan selection works
- Restore entry visible

---

## Block 10 — Premium report generation and persistence (91–100)
91. Create `PremiumInsightReport` model.
92. Build section generators for core dynamic.
93. Build section generators for attraction / glue.
94. Build section generators for friction.
95. Build section generators for hidden imbalance.
96. Build section generators for timing / outlook.
97. Build section generators for guidance and red/green summary.
98. Create `SavedScan` model + local persistence.
99. Save unlocked report to history and render premium report screen.
100. Run format, analyze, unit/widget/smoke tests for full first paid flow.

### Manual test
- Complete flow works: input -> teaser -> paywall -> unlock -> premium report -> history

---

## Immediately after Task 100
Do not rush into new features.
Next priorities should be:
1. real billing integration
2. history polish
3. notifications
4. analytics plumbing
5. copy optimization
6. teaser quality upgrade
