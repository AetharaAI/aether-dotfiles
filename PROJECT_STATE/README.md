# Project State Package

This package is the repo-local standardized project-state spine.

Root handoff rule:
- `TRUTH.md` is the single root truth/index file
- `PROJECT_STATE/` is the machine-first local state package
- `OPERATING_DOCS/` holds the heavier human-facing docs

Use it the same way across future repos:
- `AI/` = machine-readable current truth
- `HUMAN/` = explanation, contracts, and chronology
- `BOOTSTRAP/` = reusable templates/rules for new repos

Read order:
1. `AI/manifest.yaml`
2. `AI/current-state.yaml`
3. `AI/runtime-contracts.yaml`
4. `AI/repo-map.yaml`
5. `HUMAN/*` only after that
