# Last Updated

Last updated: 2026-03-23 10:48:28 EDT (-0400)
Owner: CJ
Repo: `aether-dotfiles`

## Latest changes

- Scrubbed copied API keys, token hashes, and database connection strings from historical logs and helper scripts before commit.
- Changed `scripts/gateway_test.sh` to fail closed when `API_KEY` is not set instead of carrying a placeholder key.
- Added `OPERATING_DOCS/WORKSTATION-ACCESS-PATTERN.md` as the canonical runbook for the current workstation and node-access model.
- Recorded the approved doctrine that Tailscale is the private connectivity layer, SSH keys are the trust layer, the Windows sidecar is approved for VM SSH access, and RustDesk remains the preferred Windows desktop-control path.
- Recorded that the Windows sidecar is intentionally preserved because it carries legacy browser/session access while now also acting as a usable operator console.
- Created explicit top-level `products/`, `notes/`, `artifacts/`, and `standards/` buckets to keep the repo searchable during active work.
- Moved product-specific material into `products/` and added per-product `notes/` folders.
- Added `products/scriber/` as a first-class product directory for the live desktop transcription app currently in use.
- Moved founder scratch material from `random-notes/` into `notes/random/`.
- Moved `sys-state/` into `notes/incidents/`.
- Moved audio samples, screenshots, and experiment byproducts into `artifacts/`.
- Moved the old `TRUTH/` standards bundle into `standards/truth-system/`.
- Moved loose root documents into topic-specific or canonical homes to keep the root shallow.
- Read `zsh/alias-and-scripts-source.md` and converted the alias reference into a canonical scan-first list instead of a flat pile of shortcuts.
- Split the alias catalog into promoted defaults, candidates, and compatibility commands so new shortcuts can stay visible without becoming shell clutter too early.
- Kept `zsh/ALIASES.md` as the place to scan first, while leaving executable `zsh/*.zsh` files as the promoted/default layer.
- Added more shared Docker shortcuts to the alias layer:
  - compact `dps`
  - new `dpsa`
  - `dcu`
  - `dcd`
  - `dcl`
- Captured this Docker alias batch as newly proposed defaults even though it has not been runtime-verified on every box yet.
- Reasserted the repo's role as the practical operations/sanity system for a solo founder running complex AetherPro infrastructure and business motion.
- Added `zsh/ALIASES.md` as the first human-readable alias reference.
- Standardized and documented `nvwatch='watch -n 1 nvidia-smi'` as a shared GPU-host alias for live NVIDIA inspection.
- Recorded a confirmed Voice Studio route-prefix bug:
  - gateway contract is `/v1/...`
  - UI warmup action was sending `/api/v1/...`
  - nginx blocked the invalid route before backend execution
- Recorded the working `MultiChannelAgentHarness` as a real infra/product asset:
  - all TypeScript
  - `pnpm` throughout
  - Telegram adapter currently in use
  - last known E2E path reached `L40S-90` through LiteLLM
  - current strategy leans toward a `Polymorph` demo surface instead of direct `AetherOS` reintegration
- Added `OPERATING_DOCS/TASK_QUEUE_AND_AUTOMATION_NOTES.md` to capture in-flight work, idle capacity, and automation candidates.
- Added `OPERATING_DOCS/VISION_BOARD.md` to hold the machine-readable knowledge-substrate vision and other long-range build direction.
- Recorded current reported state for:
  - electrical-doc embeddings prepared and awaiting Qdrant upsert
  - three always-on Qwen 3.5 cloud lanes
  - unused Minimax API balance and coding-plan capacity
- Added first-pass business operations content across:
  - `business/`
  - `finance/`
  - `legal/`
  - `sales/`
- Added `DOSSIER/BUSINESS_STATE/` with machine-readable and human-readable business state scaffolding.
- Filled the previously empty finance files with actual working structure.
- Added the root operating spine for this repo:
  - `AGENTS.md`
  - `INVENTORY.md`
  - standard root docs
  - standardized `PROJECT_STATE/` package
- Added the first repo-local machine-readable current state under `PROJECT_STATE/AI/`.
- Added the first repo-local human context under `PROJECT_STATE/HUMAN/`.
- Shifted repo interpretation from generic dotfiles only to AetherPro operator control slice.
- Recorded high-signal source docs now present in the repo:
  - `OPERATING_DOCS/AETHERPRO_INFRA_TOPOLOGY.md`
  - `OPERATING_DOCS/AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md`
  - `notes/random/FOUNDER-STARTER-REGISTRY.md`
  - `DOSSIER/`
  - `gpu-nodes/L40S-90/FULL_FILE_TREE-03-08-2026.md`

## Fast truth

- The highest-value live business lane is still voice.
- This repo now has enough context to document AetherPro-specific access patterns, node roles, and operator runbooks.
- `gpu-nodes/L40S-90/` is currently the richest node snapshot in this repo.
- `gpu-nodes/L40S-180/` and `gpu-nodes/L4-360/` exist as placeholders and should receive the same treatment next.
- Electrical-doc embeddings are ready and now blocked only on the Qdrant upsert step.
- Existing model and vendor credit capacity should be actively assigned to automation work.
- The working MultiChannelAgentHarness should be remembered as a sellable substrate candidate, not a forgotten side build.
- One current Voice Studio failure mode is confirmed as a UI/nginx route mismatch, not a backend warmup failure.
- Shared shell ergonomics are part of operating truth here, not incidental polish.
- Product context, scratch notes, and generated outputs now have explicit homes instead of spawning new ad hoc top-level folders.
- The Windows sidecar is now part of the active operator access pattern instead of an underused machine.

## Update rule

When something important changes, update `TRUTH.md` first, then this file, then the deeper docs.
