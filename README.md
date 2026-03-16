# aether-dotfiles

Practical operator starter kit and repo-local documentation slice for Ubuntu/Linux machines, Docker hosts, reverse proxies, self-hosted AI/realtime services, and AetherPro founder/operator sanity.

## Repo tree

```text
.
├── business/
├── DOSSIER/
├── finance/
├── legal/
├── OPERATING_DOCS/
├── PROJECT_STATE/
├── sales/
├── bootstrap/
├── docker/
├── git/
├── gpu-nodes/
├── litellm/
├── nginx/
├── operations/
├── random-notes/
├── ssh/
├── tailscale/
├── tmux/
└── zsh/
```

## What lives where

- `bootstrap/`: machine bootstrap scripts for common host roles.
- `business/`: business vocabulary, metrics, offer structure, and customer discovery notes.
- `docker/`: command references, cleanup guidance, and disk-usage triage.
- `DOSSIER/`: source operating standards and broader company/platform context.
- `finance/`: expense, vendor, pricing, and node-cost tracking.
- `git/`: day-to-day Git commands plus Hugging Face Git notes.
- `gpu-nodes/`: per-node snapshots and inventory sources.
- `legal/`: working legal/compliance outlines for voice, telephony, and consent-sensitive workflows.
- `litellm/`: self-hosted LiteLLM config and operator notes.
- `nginx/`: heavily commented reverse-proxy templates.
- `operations/`: monthly cleanup, inspection, service/audio troubleshooting, port/log references, and SSH tunnel patterns.
- `OPERATING_DOCS/`: heavier human-facing operating docs that used to clutter the root.
- `PROJECT_STATE/`: canonical repo-local machine-readable and human-readable current state.
- `random-notes/`: founder notes that still carry useful operational signal.
- `sales/`: first-customer sales motion, package framing, outreach, and proposal material.
- `ssh/`: SSH config starter and practical command examples.
- `tailscale/`: private service-sharing and access notes.
- `tmux/`: sane tmux defaults and workflow basics.
- `zsh/`: reusable aliases and shell inspection helpers.

## Fast orientation

- Read `TRUTH.md` first.
- Read `PROJECT_STATE/AI/current-state.yaml` for canonical machine-readable local truth.
- Read `OPERATING_DOCS/AETHERPRO_INFRA_TOPOLOGY.md` and `OPERATING_DOCS/AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md` for current AetherPro infra/voice context.

## Recommended add order

1. `zsh/`, `tmux/`, `ssh/`
2. `operations/`, `docker/`, `git/`
3. `bootstrap/`
4. `nginx/`
5. `tailscale/`
6. `litellm/`

Why this order: the first wave pays off immediately on every box, the middle wave hardens routine operations, and the last wave covers higher-context infrastructure services.
