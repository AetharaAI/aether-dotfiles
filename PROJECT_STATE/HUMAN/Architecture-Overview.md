# Architecture Overview

## Current project

This repository is the local AetherPro operator toolkit and documentation slice.

It started as a practical dotfiles/runbook repo and is now expanding into a founder/operator sanity layer with:
- repeatable workstation and shell tooling
- access/runbook docs for actual infra you manage
- standardized current-state packaging for future repos

## Major areas

- `bootstrap/`, `COMMUNICATION/`, `docker/`, `git/`, `nginx/`, `operations/`, `scripts/`, `ssh/`, `tailscale/`, `tmux/`, `zsh/`
  - reusable practical operator content
- `litellm/`
  - local gateway/config templates and notes
- `products/`
  - product-specific working directories with predictable `notes/` folders
- `notes/`
  - current work, incident captures, and low-friction scratch material
- `artifacts/`
  - generated outputs, samples, exports, and experiment byproducts
- `standards/`
  - reusable truth/documentation standards moved out of the root
- `cpu-nodes/`, `gpu-nodes/`, `manifests/`, `model-inventory/`, `modelcards/`
  - fleet references, inventories, and model/operator metadata
- `DOSSIER/`
  - source operating standards and broader registries
- `PROJECT_STATE/`
  - repo-local current truth

## Design boundary

This repo should carry the local slice that helps you operate.

The future Aether Control Plane repo should carry the full master dossier.
