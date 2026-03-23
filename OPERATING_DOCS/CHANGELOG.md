# CHANGELOG

## 2026-03-23

- scrubbed copied API keys, token hashes, and database connection strings from historical logs and helper scripts before commit
- updated `scripts/gateway_test.sh` to fail closed when `API_KEY` is unset instead of carrying a placeholder key
- added `OPERATING_DOCS/WORKSTATION-ACCESS-PATTERN.md` as the canonical workstation/node-access runbook
- documented the current access doctrine: Tailscale for private reachability, SSH keys for trust, Windows sidecar approved for VM SSH access, RustDesk preferred for Windows desktop control
- recorded that the preserved Windows sidecar is now a real operator console instead of a dormant asset
- created `products/`, `notes/`, `artifacts/`, and `standards/` to separate active operator docs from product context, scratch material, outputs, and reusable standards
- moved product directories into `products/` and added per-product `notes/` folders
- added `products/scriber/` as a first-class product directory for the live desktop transcription app
- moved founder scratch material from `random-notes/` into `notes/random/`
- moved `sys-state/` into `notes/incidents/`
- moved audio samples, screenshots, and experiment outputs into `artifacts/`
- moved the old `TRUTH/` documentation kit into `standards/truth-system/`
- moved loose root documents into topic-specific or canonical homes to keep the root shallow
- updated repo truth docs and indexes to reflect the new structure

## 2026-03-12

- read `zsh/alias-and-scripts-source.md` and turned `zsh/ALIASES.md` into the canonical scan-first alias list
- split aliases into promoted defaults, candidates, and compatibility commands
- documented the repo more explicitly as the solo-founder operations/sanity layer for AetherPro
- added `zsh/ALIASES.md` as the first fast human-readable alias reference
- standardized and documented `nvwatch='watch -n 1 nvidia-smi'` for GPU hosts
- updated the shared Docker alias set with compact `dps`, new `dpsa`, and the documented `dcu`/`dcd`/`dcl` shortcuts
- updated root/current-state docs to treat shared shell ergonomics as part of operating truth

## 2026-03-09

- created the initial operator toolkit scaffold across `bootstrap/`, `docker/`, `git/`, `nginx/`, `operations/`, `ssh/`, `tailscale/`, `tmux/`, `zsh/`, and `litellm/`
- added business operations content across `business/`, `finance/`, `legal/`, and `sales/`
- added `DOSSIER/BUSINESS_STATE/` with AI/HUMAN/BOOTSTRAP structure
- added `OPERATING_DOCS/TASK_QUEUE_AND_AUTOMATION_NOTES.md` for in-flight work and underused capacity
- added `OPERATING_DOCS/VISION_BOARD.md` for longer-range build direction
- added `README.md` as the repo entrypoint
- ingested new high-signal repo context:
  - `OPERATING_DOCS/AETHERPRO_INFRA_TOPOLOGY.md`
  - `DOSSIER/`
  - `OPERATING_DOCS/AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md`
  - `notes/random/FOUNDER-STARTER-REGISTRY.md`
  - `gpu-nodes/L40S-90/FULL_FILE_TREE-03-08-2026.md`
- added the root operating spine:
  - `AGENTS.md`
  - `TRUTH.md`
- added standardized `PROJECT_STATE/` package for this repo
- moved heavy operating docs under `OPERATING_DOCS/` to keep the root shallow
