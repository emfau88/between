# Architecture Notes

This repository follows the planning pack in `love_insight_scanner_codex_pack`.

Current guardrails:
- app-wide state belongs in `lib/app/` or `lib/core/`, not inside feature presentation folders
- feature code should stay split into `data`, `domain`, and `presentation`
- reusable UI belongs in `lib/shared/widgets/`
- generated localization files are excluded from hand-edited lint enforcement

File size discipline:
- prefer files under 250-300 LOC
- if a file must exceed that size, document why near the top of the file
- split mixed responsibilities before adding more logic
