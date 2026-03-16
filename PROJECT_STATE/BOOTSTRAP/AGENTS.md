# Repo Operating Rules

## Canonical Project State

Read these first:
- `TRUTH.md`
- `PROJECT_STATE/AI/manifest.yaml`
- `PROJECT_STATE/AI/current-state.yaml`
- `PROJECT_STATE/AI/runtime-contracts.yaml`
- `PROJECT_STATE/AI/repo-map.yaml`

## Update Rules

- if architecture changes, update `PROJECT_STATE/HUMAN/Architecture-Overview.md` and `PROJECT_STATE/AI/repo-map.yaml`
- if runtime behavior changes, update `PROJECT_STATE/HUMAN/Runtime-Contracts.md` and `PROJECT_STATE/AI/runtime-contracts.yaml`
- if operating truth changes, update `TRUTH.md` and `PROJECT_STATE/AI/current-state.yaml`
- if chronology matters, update `PROJECT_STATE/HUMAN/Changelog.md`

## Safety Rules

- no secrets
- prefer explicit contracts over vague prose
- keep local truth local; do not pretend one repo owns everything
