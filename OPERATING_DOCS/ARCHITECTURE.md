# ARCHITECTURE

## Role

This repo is a local operator/tooling/documentation repo, not a deployable product service.

It combines:
- shell and workstation helpers
- host/bootstrap templates
- access/runbook docs
- AetherPro-specific infra context needed for day-to-day operation

## Major areas

- `bootstrap/`
  - Ubuntu, VM, Docker-host, and workstation bootstrap scripts
- `docker/`, `git/`, `nginx/`, `operations/`, `ssh/`, `tailscale/`, `tmux/`, `zsh/`
  - practical operator templates and cheat sheets
- `litellm/`
  - local LiteLLM deployment/template notes
- `DOSSIER/`
  - local copy of higher-order operating standards and registries
- `PROJECT_STATE/`
  - canonical local machine-readable and human-readable current state
- `gpu-nodes/`
  - node snapshots and inventory sources
- `random-notes/`
  - founder-level working notes that still contain useful signal

## Current design rule

This repo should document the local slice of truth that helps you operate fast.

It should not duplicate the entire company dossier if that truth belongs elsewhere.
