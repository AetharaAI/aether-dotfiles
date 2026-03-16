# AGENTS.md

## Purpose

This repo is the local AetherPro operator toolkit and documentation slice.

It is not the company-wide master dossier. It is the repo-local control surface for:
- shell and workstation/operator ergonomics
- SSH, tmux, Docker, nginx, Tailscale, and LiteLLM runbooks
- AetherPro infra notes that directly affect day-to-day operations
- standardized `PROJECT_STATE/` structure that can be reused across future repos

## Read Order

Before making structural or documentation changes, read:
1. `TRUTH.md`
2. `PROJECT_STATE/AI/current-state.yaml`
3. `PROJECT_STATE/AI/runtime-contracts.yaml`
4. `PROJECT_STATE/AI/repo-map.yaml`
5. `PROJECT_STATE/HUMAN/Architecture-Overview.md`

If you need business/platform context, then read:
1. `OPERATING_DOCS/AETHERPRO_INFRA_TOPOLOGY.md`
2. `DOSSIER/OPERATING_DOSSIER.md`
3. `OPERATING_DOCS/AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md`
4. `random-notes/FOUNDER-STARTER-REGISTRY.md`

## Repo Rules

1. No secrets in docs, templates, or project-state files.
2. Root should stay shallow.
3. `TRUTH.md` is the single root truth/index file.
4. `PROJECT_STATE/AI/*` is the canonical machine-readable local truth.
5. If architecture changes, update:
   - `OPERATING_DOCS/ARCHITECTURE.md`
   - `PROJECT_STATE/HUMAN/Architecture-Overview.md`
   - `PROJECT_STATE/AI/repo-map.yaml`
6. If operating truth changes, update:
   - `TRUTH.md`
   - `OPERATING_DOCS/PROJECT_STATE.md`
   - `OPERATING_DOCS/LAST_UPDATED.md`
   - `PROJECT_STATE/AI/current-state.yaml`
7. If usage contracts change, update:
   - `OPERATING_DOCS/DEPLOYMENT.md`
   - `PROJECT_STATE/HUMAN/Runtime-Contracts.md`
   - `PROJECT_STATE/AI/runtime-contracts.yaml`
8. If anything materially changes over time, add a dated note to:
   - `OPERATING_DOCS/CHANGELOG.md`
   - `PROJECT_STATE/HUMAN/Changelog.md`

## Scope Boundary

- This repo owns local operator tooling and documentation.
- It may mirror relevant AetherPro infra context, but it must not become a competing company-wide master dossier.
- The company-wide master dossier belongs in the future Aether Control Plane repo.

## Current Priority

Use this repo to reduce founder/operator overhead first:
- keep access patterns documented
- keep node/domain/service truth obvious
- keep templates practical
- prefer current operating reality over aspirational documentation
