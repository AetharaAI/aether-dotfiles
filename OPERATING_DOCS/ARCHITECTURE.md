# ARCHITECTURE

## Role

This repo is a local operator/tooling/documentation repo, not a deployable product service.

It combines:
- shell and workstation helpers
- host/bootstrap templates
- access/runbook docs
- AetherPro-specific infra context needed for day-to-day operation

## Major areas

- `bootstrap/`, `COMMUNICATION/`, `docker/`, `git/`, `nginx/`, `operations/`, `scripts/`, `ssh/`, `tailscale/`, `tmux/`, `zsh/`
  - practical operator templates and cheat sheets
- `litellm/`
  - local LiteLLM deployment/template notes
- `products/`
  - product-specific working directories with predictable `notes/`
- `notes/`
  - current work, incident captures, and scratch material
- `artifacts/`
  - generated outputs, samples, screenshots, and experiment byproducts
- `standards/`
  - reusable truth/documentation standards moved out of the root
- `cpu-nodes/`, `gpu-nodes/`, `manifests/`, `model-inventory/`, `modelcards/`
  - fleet references, inventories, node mirrors, and model metadata
- `DOSSIER/`
  - local copy of higher-order operating standards and registries
- `PROJECT_STATE/`
  - canonical local machine-readable and human-readable current state

## Current design rule

This repo should document the local slice of truth that helps you operate fast.

It should not duplicate the entire company dossier if that truth belongs elsewhere.
