# Products

## Purpose
This directory holds product-specific working material.

Each product gets its own folder so product docs do not spill into the repo root or into unrelated operator directories.

## Current Products
- `mcpfabric/`: MCP orchestration and A2A product material.
- `perceptor/`: multimodal perception platform specs and architecture docs.
- `polymorph/`: internal operator/control-plane substrate material.
- `scriber/`: desktop real-time transcription product lane.
- `syndicate/`: Syndicate product notes and legal/readiness material.
- `voiceops/`: voice-agent and telephony product material.

## Product Folder Rule
Each product directory should keep:
- `README.md` for the product summary and folder rules
- `docs/` for stable product docs, briefs, specs, or plans
- `notes/` for product-specific scratch notes, status logs, and temporary working material

If a product generates raw outputs, samples, or experiments, prefer `artifacts/` with the product slug in the path instead of cluttering the product root.
