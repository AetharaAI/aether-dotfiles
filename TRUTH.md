# TRUTH

Last updated: 2026-03-23 10:48:28 EDT (-0400)

This is the one root truth/index document for this repo.

If you are a fresh agent or a future tired human, start here.

## What this repo is

`aether-dotfiles` is the local AetherPro operator toolkit and documentation slice.

It exists to reduce founder/operator overhead by keeping:
- practical shell and host tooling
- access and troubleshooting runbooks
- local infra context that materially affects operations
- business, finance, legal, and sales working docs tied to real revenue motion
- a reusable machine-first `PROJECT_STATE/` pattern

It should also be treated as the working operations/sanity system for a solo founder managing a lot of moving parts at once, not just a generic dotfiles repo.

## Read order

1. `AGENTS.md`
2. `TRUTH.md`
3. `PROJECT_STATE/AI/current-state.yaml`
4. `PROJECT_STATE/AI/runtime-contracts.yaml`
5. `PROJECT_STATE/AI/repo-map.yaml`
6. `OPERATING_DOCS/LAST_UPDATED.md`

Then read only the heavier documents you actually need.

## Heavy docs live here

All heavyweight human-facing operating docs have been moved under `OPERATING_DOCS/`.

High-signal files:
- `OPERATING_DOCS/LAST_UPDATED.md`
- `OPERATING_DOCS/INVENTORY.md`
- `OPERATING_DOCS/PROJECT_STATE.md`
- `OPERATING_DOCS/ARCHITECTURE.md`
- `OPERATING_DOCS/DEPLOYMENT.md`
- `OPERATING_DOCS/ROADMAP.md`
- `OPERATING_DOCS/BACKLOG.md`
- `OPERATING_DOCS/DECISIONS.md`
- `OPERATING_DOCS/CHANGELOG.md`
- `OPERATING_DOCS/AETHERPRO_INFRA_TOPOLOGY.md`
- `OPERATING_DOCS/AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md`
- `OPERATING_DOCS/WORKSTATION-ACCESS-PATTERN.md`
- `OPERATING_DOCS/TASK_QUEUE_AND_AUTOMATION_NOTES.md`
- `OPERATING_DOCS/VISION_BOARD.md`

## Machine-first rule

- Root should stay shallow.
- `PROJECT_STATE/AI/` is canonical machine-readable local truth.
- `OPERATING_DOCS/` holds deeper human-facing explanation and chronology.
- `TRUTH.md` is the root handoff index that points to the rest.
- `products/`, `notes/`, `artifacts/`, and `standards/` keep product context, scratch material, generated outputs, and reusable standards out of the operator-doc spine.

## Current fast truth

- Voice remains the highest-value operating lane.
- `gpu-nodes/L40S-90/` is currently the richest node snapshot in this repo.
- `L40S-180` and `L4-360` still need the same snapshot treatment.
- The generic runbooks now need an AetherPro-specific rewrite around actual nodes, domains, tunnels, and the VoiceOps/Twilio lane.
- The repo now includes a first business-ops layer across `business/`, `finance/`, `legal/`, `sales/`, and `DOSSIER/BUSINESS_STATE/`.
- Shared shell ergonomics matter here too; `zsh/ALIASES.md` is now the canonical scan-first alias index, grounded in `zsh/alias-and-scripts-source.md`, with promoted defaults separated from still-candidate shortcuts like `nvproc`, `dcps`, and Aether-specific compose helpers.
- Electrical-doc embeddings have been prepared and embedded and now need upsert into Qdrant.
- Three always-on Qwen 3.5 cloud lanes and unused Minimax balance/plan capacity should be treated as automation fuel, not shelfware.
- A working `MultiChannelAgentHarness` exists and should be treated as a real portable substrate asset, with `Polymorph` now the more likely demo-surface target than direct `AetherOS` reintegration.
- A confirmed Voice Studio failure path is a frontend `/api/v1/...` route mismatch against a gateway contract that is actually `/v1/...`; nginx blocks it before backend execution.
- Product-specific working material now lives under `products/`, with per-product `notes/` folders, and general scratch material now lives under `notes/` instead of ad hoc top-level folders.
- The current workstation pattern is now explicit: Ubuntu remains the primary operator surface, the Windows sidecar is approved for SSH access into the VM fleet over Tailscale, and RustDesk remains the preferred Windows desktop-control path.
