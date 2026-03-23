# Changelog

## 2026-03-23

- scrubbed copied credentials and token hashes from run logs, notes, and helper scripts before commit
- changed `scripts/gateway_test.sh` so it now requires an explicit `API_KEY` instead of shipping with a baked-in placeholder
- added a canonical workstation/node-access runbook under `OPERATING_DOCS/WORKSTATION-ACCESS-PATTERN.md`
- recorded the approved Windows sidecar access doctrine and the current Tailscale-plus-SSH trust model
- created `products/`, `notes/`, `artifacts/`, and `standards/` as explicit top-level buckets
- moved product-specific material into `products/` and added per-product `notes/` folders
- added `products/scriber/` as a first-class product directory with a starter structure
- moved founder scratch material from `random-notes/` into `notes/random/`
- moved `sys-state/` into `notes/incidents/`
- moved generated audio, exports, screenshots, and experiment captures into `artifacts/`
- moved the old `TRUTH/` standards bundle into `standards/truth-system/`
- updated repo truth/docs to treat the new structure as canonical

## 2026-03-12

- read the alias brainstorm doc and promoted `zsh/ALIASES.md` into the canonical scan-first alias list
- split aliases into promoted, candidate, and compatibility tiers
- recorded the repo more explicitly as the solo-founder operations and sanity layer
- added a first `zsh/ALIASES.md` reference doc
- documented `nvwatch='watch -n 1 nvidia-smi'` as a shared GPU-box alias
- added more shared Docker aliases including `dpsa` and the compact `dps` view
- synchronized root and machine-readable state with that operating-truth change

## 2026-03-09

- created the first repo-local `PROJECT_STATE/` package
- added root operating docs and `AGENTS.md`
- collapsed the root to a shallow pattern with `TRUTH.md` as the single root truth/index file
- reclassified the repo as an AetherPro operator/docs slice, not just a generic dotfiles scaffold
- recorded the current highest-signal local source docs for topology, Voice Studio, founder registry, and L40S-90 node snapshot
