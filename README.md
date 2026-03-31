# Love Insight Scanner

Flutter MVP for emotionally framed relationship insights, built in small blocks from the planning pack in `love_insight_scanner_codex_pack`.

## Current Status

Block 1 is complete:
- app shell
- theme skeleton
- DE/EN localization bootstrap
- placeholder router
- shared base widgets

Block 2 foundation adds:
- stricter linting
- lightweight local settings persistence
- startup consent gating
- placeholder legal/settings surfaces

## Architecture Discipline

The project follows a feature-first, layered Flutter structure:
- `lib/app/` for app-wide shell concerns such as router, theme, localization, locale, and startup wiring
- `lib/core/` for shared cross-feature config and analytics primitives
- `lib/features/` for feature-specific data, domain, and presentation code
- `lib/shared/` for reusable UI building blocks only

Rules for keeping the codebase healthy:
- no business logic inside widget trees
- no god files or giant all-purpose services
- prefer focused files under roughly 250-300 LOC
- if a file grows beyond that, split it or add a short justification comment before keeping it large
- app-wide concerns should not live inside a feature presentation folder

## Quality Checks

Use these commands after meaningful changes:

```bash
dart format .
flutter analyze
flutter test
```
