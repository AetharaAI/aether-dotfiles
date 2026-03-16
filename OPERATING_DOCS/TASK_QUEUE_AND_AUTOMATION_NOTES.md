# Task Queue and Automation Notes

Last updated: 2026-03-09 20:07:13 EDT (-0400)
Owner: CJ

Purpose: capture in-flight work, underused capacity, and automation candidates before they disappear into memory.

## Active work items

### Voice Studio route-prefix mismatch

Status:
- diagnosed on March 10, 2026
- gateway endpoint family is `/v1/...`
- UI action was sending `/api/v1/...`
- nginx blocked the invalid route before backend execution

Concrete example:
- failing UI path: `/api/v1/tts/studio/routes/moss_voice_generator/warmup`
- expected path family: `/v1/tts/studio/routes/{route_name}/warmup`

Next action:
- fix the frontend route construction to use the actual `/v1/...` contract
- audit other studio UI actions for the same prefix mismatch

Why it matters:
- this is easy to misread as a backend or model warmup failure
- preserving the diagnosis saves time chasing gateway and sidecar ghosts

### MultiChannelAgentHarness

Status:
- working harness exists
- all TypeScript
- `pnpm` throughout
- designed to connect securely to social channels through preconfigured adapters
- currently using the Telegram adapter
- last known end-to-end contact path reached the self-hosted `L40S-90` node through LiteLLM
- includes a provider selector
- native provider posture is OpenAI-compatible

Strategic note:
- before the current `MiniCPM` and `Nanbeige` model swap on `L40S-90`, `AetherOS` at `aetherpro.tech` was wired to the same node
- current thinking is that if this harness is integrated into anything, the better fit may be a demo-surface version of `Polymorph`
- reason: `Polymorph` needs a public demo surface and the portable agent substrate angle is likely easier to sell once people can see it

Next action:
- document the harness repo/path, current adapter layout, provider-selector behavior, and last-known working runtime profile
- decide whether the next integration target is `AetherOS` or a `Polymorph` demo surface

Why it matters:
- this is already a working portable substrate, not an idea
- it is exactly the kind of asset that gets forgotten unless it is captured in the operating record

### Electrical docs embedding pipeline

Status:
- source docs pulled and processed
- chunking completed
- embeddings created
- not yet upserted into Qdrant

Reported working path:
- `/home/cory/Aether-Voice-Platform/electrical-docs/`

Next action:
- upsert the prepared electrical-doc embeddings into the Qdrant collection
- document collection name, payload schema, and retrieval path once done

Why it matters:
- this is a concrete machine-readable knowledge asset tied to real domain expertise
- it is exactly the sort of thing that should be handed to autonomous pipelines once the boring glue is documented

## Capacity and credits that should not sit idle

### Qwen 3.5 cloud models

Reported state:
- three Qwen 3.5 models are already running on cloud GPUs
- they can stay running 24/7
- current incremental cost is effectively zero because the GPUs are already active

Immediate implication:
- use them for background agent work, queue processing, indexing, and automation before spending on new inference paths

### Minimax API balance

Reported state:
- account: `DJYori3030@gmail.com`
- API balance: `$50.80`
- this balance should be intentionally burned on useful experiments or production-adjacent work instead of sitting idle

Potential uses:
- voice or media generation experiments
- coding-agent or workflow experiments if the plan allows it
- benchmark or quality comparison runs against current providers

### Minimax coding plan

Reported state:
- low-cost paid plan
- very high free daily usage quota
- user recall was roughly `1,000` coding actions/ops per day
- exact quota still needs confirmation

Immediate implication:
- document the actual quota
- route cheap automation tasks to that lane if it is reliable enough

## Automation opportunities

- scan Voice Studio frontend route construction for `/api/v1` vs `/v1` mismatches before backend debugging
- MultiChannelAgentHarness demo-surface packaging for Polymorph
- electrical-doc embedding upsert and registry writeback
- node and vendor cost ingestion into finance trackers
- prospect-list enrichment and scoring
- model capacity routing across already-running Qwen lanes
- background generation of retrieval catalogs and corpus registries

## Queue discipline

For every future note, capture:
- current status
- exact path or system
- next action
- why it matters
- what can be delegated to autonomous work
