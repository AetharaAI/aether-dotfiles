# PROJECT_STATE

Last updated: 2026-03-12 07:13:19 EDT (-0400)

## What this repo is

This repo is the local AetherPro operator toolkit and documentation slice.

It currently serves three jobs:
- reusable Linux/operator templates and shell tooling
- infra/context runbooks for the AetherPro estate
- seed standard for the reusable `PROJECT_STATE/` package

It also functions as the day-to-day operations/sanity layer for a solo founder juggling infra, customers, vendors, and finance at the same time.

## Current reality

- The repo started as a dotfiles/operator-template repo.
- It now also carries local documentation context for AetherPro domains, GPU nodes, Voice Studio, and founder operations.
- Shared operator defaults across boxes, like the `nvwatch` GPU inspection alias and compact Docker shortcuts like `dps` and `dpsa`, are part of the useful local truth this repo should retain.
- The alias layer now has an explicit promoted-vs-candidate split so untested ideas can stay visible in one canonical scan doc without instantly becoming shared defaults.
- The local documentation surface is now large enough that machine-readable project-state is justified.

## Current blockers

- The repo has only one deep GPU node snapshot so far: `L40S-90`.
- The current operator docs are still mostly generic and need an AetherPro-specific pass.
- Root docs did not exist before this pass, so there was no fast local truth file.

## Next actions

1. Rewrite the current generic runbooks around actual AetherPro nodes, surfaces, and tunnels.
2. Ingest `L4-360` and `L40S-180` snapshots once they exist.
3. Add VoiceOps/Twilio/telephony runbooks because that lane is now a paid business dependency.
4. Keep `PROJECT_STATE/` synchronized as the repo becomes the founder/operator sanity layer.
