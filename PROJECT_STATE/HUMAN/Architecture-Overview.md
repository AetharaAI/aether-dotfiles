# Architecture Overview

## Current project

This repository is the local AetherPro operator toolkit and documentation slice.

It started as a practical dotfiles/runbook repo and is now expanding into a founder/operator sanity layer with:
- repeatable workstation and shell tooling
- access/runbook docs for actual infra you manage
- standardized current-state packaging for future repos

## Major areas

- `bootstrap/`, `docker/`, `git/`, `nginx/`, `operations/`, `ssh/`, `tailscale/`, `tmux/`, `zsh/`
  - reusable practical operator content
- `litellm/`
  - local gateway/config templates and notes
- `DOSSIER/`
  - source operating standards and broader registries
- `PROJECT_STATE/`
  - repo-local current truth
- `gpu-nodes/`
  - host snapshots and node context
- `random-notes/`
  - founder working notes with still-useful operational signal

## Design boundary

This repo should carry the local slice that helps you operate.

The future Aether Control Plane repo should carry the full master dossier.
