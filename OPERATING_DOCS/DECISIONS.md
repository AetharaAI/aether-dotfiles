# DECISIONS

## 2026-03-09

### Decision
Add a root `AGENTS.md` and standardized `PROJECT_STATE/` package to `aether-dotfiles`.

### Why
The repo now contains enough AetherPro-specific operational context that loose notes are no longer enough.

### Impact
- the repo gets a canonical local truth layer
- future updates have a stable place to land
- the same package can now be reused across other repos

## 2026-03-09

### Decision
Use `TRUTH.md` as the single root truth/index doc, with deeper docs living under `OPERATING_DOCS/`.

### Why
The full dossier is heavy and root clutter makes fresh orientation worse, not better.

### Impact
- fast scan for recent state
- one obvious root handoff point for fresh agents
- deeper docs still exist without crowding the root
