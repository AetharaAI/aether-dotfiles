# node cost tracker

Purpose: track real node economics, not just current cash paid.

## Nodes to track

| Node | Role | Provider | Resource Type | Retail Hourly | Est. Full Monthly | Credit Applied | Cash Paid | Owner | Workloads | Revenue Support |
|---|---|---|---|---|---|---|---|---|---|---|
| L40S-180 | core inference | TBD | dual-GPU VM | TBD | TBD | TBD | TBD | CJ | primary reasoning / coding lane | direct |
| L40S-90 | multimodal / support inference | TBD | single-GPU VM | TBD | TBD | TBD | TBD | CJ | multimodal / utility / agent support | indirect-direct |
| L4-360 | voice and services | TBD | 4x L4 VM | TBD | TBD | TBD | TBD | CJ | ASR, TTS, embeddings, reranker, Voice Studio | direct |
| C3-32 | control plane | TBD | CPU VM | TBD | TBD | TBD | TBD | CJ | gateway, VoiceOps, orchestration | direct |
| R3-64 | data spine | TBD | CPU/storage VM | TBD | TBD | TBD | TBD | CJ | Postgres, Redis, Mongo, vector DBs | indirect-direct |

## Cost rule

For each node, track:
- full retail rate
- current credit or promo reduction
- actual cash paid
- workload served
- whether it supports direct revenue, internal leverage, or both

## Why this matters

If you cannot estimate full monthly cost without credits, you do not know your real pricing floor.
