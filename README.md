# aether-dotfiles

Practical operator starter kit and repo-local documentation slice for Ubuntu/Linux machines, Docker hosts, reverse proxies, self-hosted AI/realtime services, and AetherPro founder/operator sanity.

## Repo tree

```text
.
├── artifacts/
├── business/
├── COMMUNICATION/
├── DOSSIER/
├── finance/
├── legal/
├── OPERATING_DOCS/
├── PROJECT_STATE/
├── bootstrap/
├── cpu-nodes/
├── docker/
├── git/
├── gpu-nodes/
├── litellm/
├── manifests/
├── model-inventory/
├── modelcards/
├── nginx/
├── notes/
├── operations/
├── products/
├── sales/
├── scripts/
├── ssh/
├── standards/
├── tailscale/
├── tmux/
└── zsh/
```

## What lives where

- `artifacts/`: generated outputs, audio samples, exports, screenshots, and experiment byproducts that should not live beside active docs.
- `bootstrap/`: machine bootstrap scripts for common host roles.
- `business/`: business vocabulary, metrics, offer structure, and customer discovery notes.
- `COMMUNICATION/`: short operator-facing references for clear speech, writing, and prompting.
- `docker/`: command references, cleanup guidance, and disk-usage triage.
- `DOSSIER/`: source operating standards and broader company/platform context.
- `finance/`: expense, vendor, pricing, and node-cost tracking.
- `git/`: day-to-day Git commands plus Hugging Face Git notes.
- `cpu-nodes/`: CPU-node snapshots, mirrored structures, and host-specific reference material.
- `gpu-nodes/`: per-node snapshots and inventory sources.
- `legal/`: working legal/compliance outlines for voice, telephony, and consent-sensitive workflows.
- `litellm/`: self-hosted LiteLLM config and operator notes.
- `manifests/`: canonical automation and operator manifest files.
- `model-inventory/`: model inventory runs, exported inventories, and related tooling.
- `modelcards/`: model reference docs and PDFs.
- `nginx/`: heavily commented reverse-proxy templates.
- `notes/`: current notes, incident captures, and low-friction scratch material that still matters.
- `operations/`: monthly cleanup, inspection, service/audio troubleshooting, port/log references, and SSH tunnel patterns.
- `OPERATING_DOCS/`: heavier human-facing operating docs that used to clutter the root.
- `products/`: per-product working directories with a shared layout and product-specific `notes/`.
- `PROJECT_STATE/`: canonical repo-local machine-readable and human-readable current state.
- `sales/`: first-customer sales motion, package framing, outreach, and proposal material.
- `scripts/`: reusable shell helpers for stack, disk, model, and gateway operations.
- `ssh/`: SSH config starter and practical command examples.
- `standards/`: reusable documentation and truth-system standards.
- `tailscale/`: private service-sharing and access notes.
- `tmux/`: sane tmux defaults and workflow basics.
- `zsh/`: reusable aliases and shell inspection helpers.

## Fast orientation

- Read `TRUTH.md` first.
- Read `PROJECT_STATE/AI/current-state.yaml` for canonical machine-readable local truth.
- Read `OPERATING_DOCS/AETHERPRO_INFRA_TOPOLOGY.md` and `OPERATING_DOCS/AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md` for current AetherPro infra/voice context.
- Read `products/README.md` when you need product-specific context.
- Use `notes/` for active scratch work instead of creating new ad hoc top-level directories.

## Recommended add order

1. `zsh/`, `tmux/`, `ssh/`
2. `operations/`, `docker/`, `git/`
3. `bootstrap/`
4. `nginx/`
5. `tailscale/`
6. `litellm/`
7. `products/`, `notes/`, `artifacts/`

Why this order: the first wave pays off immediately on every box, the middle wave hardens routine operations, and the last wave covers higher-context infrastructure services.
