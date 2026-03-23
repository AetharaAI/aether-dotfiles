# AetherPro Operator Control Document
Last Updated: YYYY-MM-DD
Owner: CJ / AetherPro Technologies
Purpose: Living operator document for infrastructure, services, products, routing, dependencies, and go-to-market execution.

---

## 1. Executive Snapshot

### Current Mission-Critical Priorities
- [ ] Sell first voice agent deployments
- [ ] Finalize outbound prospect list
- [ ] Launch ad pipeline with aligned audio/video
- [ ] Maintain infra accuracy
- [ ] Continue Echo fleet/operator system buildout

### Current Revenue Paths
- Voice agents
- AI agents / agent deployments
- Sovereign inference / model endpoints
- MCP / orchestration infrastructure
- Marketplace / coordination layer products

### Current Bottlenecks
- [ ] Sales outreach system not yet fully operational
- [ ] Paid acquisition not yet active
- [ ] Offer packaging needs tightening
- [ ] Some infra/docs not fully normalized
- [ ] Need hiring plan once revenue starts

### This Week's Top 5
1.
2.
3.
4.
5.

---

## 2. Product Surface Inventory

| Product / Surface | Domain / Subdomain | Public / Internal | Status | Primary Purpose | Backing Node | Notes |
|---|---|---:|---|---|---|---|
| AetherEcho |  |  |  | Operator cockpit / echo fleet control |  |  |
| Aether Voice Console |  |  |  | Voice agent control / telephony / TTS-ASR ops |  |  |
| Syndicate | syndicateai.co | Public | Live / Early | Coordination layer / listing marketplace |  | Needs favicon/logo/polish |
| Studio | studio.aetherpro.us | Public |  |  |  |  |
| MCP Fabric | mcpfabric.space |  |  | MCP coordination layer |  |  |
| Synaptic | synapticai.io |  |  |  |  |  |
| OpenCall Agent ("Victor") | Telegram + internal endpoint | Internal | Live | Autonomous helper / CPU node utility agent |  | Need exact host recorded |
| Passport / IAM |  |  |  | Identity / auth plane |  |  |
| Aether Gateway |  | Internal / External |  | Unified model routing / API gateway |  |  |

---

## 3. Domain → Product → Service → Node Routing Matrix

| Domain / Subdomain | Product | Service / App | Container / Stack | Node | Protocol | Auth | Exposure | Source of Truth |
|---|---|---|---|---|---|---|---|---|
| syndicateai.co | Syndicate | Web frontend |  |  | HTTPS |  | Public |  |
| syndicateai.co/browse | Syndicate | Listing browser |  |  | HTTPS | Optional | Public |  |
| syndicateai.co/post | Syndicate | Listing submission flow |  |  | HTTPS | Optional / TBD | Public |  |
| studio.aetherpro.us | Studio | Public-facing app |  |  | HTTPS |  | Public |  |
| mcpfabric.space | MCP Fabric | MCP orchestration layer |  |  | HTTPS |  |  |  |
| synapticai.io | Synaptic |  |  |  | HTTPS |  |  |  |
|  | AetherEcho | Echo cockpit frontend |  |  | HTTPS / WS |  | Internal / Private |  |
|  | Aether Gateway | Inference router |  |  | HTTP / HTTPS | API key | Internal / Controlled |  |
|  | OpenCall / Victor | Telegram-linked agent |  | CPU node TBD | Telegram / internal API | Internal | Private |  |

> Rule: every public-facing thing gets mapped all the way down to the actual node.

---

## 4. Node Inventory

### Node: L40S-180
- **Role:** Primary heavy inference node
- **Environment:** OVHcloud
- **Status:** Production
- **Criticality:** Tier 0
- **Replaceability:** Low
- **Last Verified:** YYYY-MM-DD

#### Current Workloads
- Current primary model: `Mistral-Small-4-119B-2603`
- Backup model: `Qwen 3.5 122B` (or exact backup identifier)
- Serving stack:
- Exposed through:
- Used by products:
- Current max context:
- GPU allocation notes:
- Concurrency notes:

#### Failure Impact
- What breaks if this node goes down:
  -
  -
  -

#### Dependencies
- Depends on:
  - gateway
  - auth
  - storage
  - network
  - monitoring

#### Source of Truth
- Compose path:
- Env file name:
- Repo path:
- Runbook:

---

### Node: L40S-90
- **Role:** Secondary inference / specialized runtime
- **Environment:** OVHcloud
- **Status:**
- **Criticality:**
- **Replaceability:**
- **Last Verified:** YYYY-MM-DD

#### Current Workloads
- Active models:
- Backup models:
- Serving stack:
- Exposed through:
- Used by:
- Notes:

#### Failure Impact
-
-
-

#### Source of Truth
- Compose path:
- Env file name:
- Repo path:
- Runbook:

---

### Node: L4-360
- **Role:** Full stack model node / multi-model workload
- **Environment:** OVHcloud
- **Status:**
- **Criticality:**
- **Replaceability:**
- **Last Verified:** YYYY-MM-DD

#### Current Workloads
- Active models:
- Embeddings:
- Reranker:
- Vision:
- Utility services:
- Notes:

#### Failure Impact
-
-
-

#### Source of Truth
- Compose path:
- Env file name:
- Repo path:
- Runbook:

---

### Node: R3-64
- **Role:** Core data plane / Triad spine / memory + state services
- **Environment:** OVHcloud
- **Status:**
- **Criticality:** Tier 0
- **Replaceability:** Low
- **Last Verified:** YYYY-MM-DD

#### Current Workloads
- Postgres:
- Redis / Valkey:
- Weaviate / Qdrant / Mongo:
- Auth services:
- Internal APIs:
- Notes:

#### Failure Impact
-
-
-

#### Source of Truth
- Compose path:
- Env file name:
- Repo path:
- Runbook:

---

### Node: CPU Utility Node
- **Role:** Utility agents / Telegram agents / lightweight automation
- **Environment:**
- **Status:**
- **Criticality:**
- **Replaceability:** Medium / High
- **Last Verified:** YYYY-MM-DD

#### Current Workloads
- OpenCall / Victor
- MCP support services
- Background workers
- Notes:

#### Failure Impact
-
-
-

#### Source of Truth
- Compose path:
- Env file name:
- Repo path:
- Runbook:

---

## 5. Model Inventory

| Model Name | Role | Node | Precision / Quant | Serving Layer | Context Limit | Current / Backup / Staged | Used By | Last Changed |
|---|---|---|---|---|---:|---|---|---|
| Mistral-Small-4-119B-2603 | Primary reasoning / operator brain | L40S-180 |  |  | 32768 | Current | Echo One / Gateway | 2026-03-19 |
| Qwen 3.5 122B | Backup / alternate reasoning | L40S-180 |  |  |  | Backup |  |  |
|  | Embeddings | L4-360 |  |  |  | Current |  |  |
|  | Reranker | L4-360 |  |  |  | Current |  |  |
|  | Vision |  |  |  |  |  |  |  |
|  | TTS model |  |  |  |  |  | Voice stack |  |
|  | ASR model |  |  |  |  |  | Voice stack |  |

> Rule: every model entry needs a role. No orphan weights.

---

## 6. Service Inventory

| Service | Function | Node | Stack / Container | Input | Output | Public / Internal | Health | Last Verified |
|---|---|---|---|---|---|---|---|---|
| Gateway | Unified routing |  |  | API requests | Model responses |  |  |  |
| ASR | Speech-to-text |  |  | Audio | Transcript |  |  |  |
| TTS | Text-to-speech |  |  | Text | Audio |  |  |  |
| Embeddings | Vector creation |  |  | Text / docs | Vectors |  |  |  |
| Reranker | Retrieval scoring |  |  | Query + candidates | Ranked list |  |  |  |
| Redis / Valkey | State / queue / pubsub |  |  | Events | Events / cache | Internal |  |  |
| Postgres | Structured system data |  |  | CRUD | State | Internal |  |  |
| Mongo | Document / flexible store |  |  | JSON docs | JSON docs | Internal |  |  |
| Telegram Agent | Remote helper agent |  |  | Telegram messages | Action / response | Internal |  |  |

---

## 7. Dependency Chains

### AetherEcho
`Frontend -> Gateway -> Primary model node -> Memory/state services -> Tool services`

### Voice Agent Stack
`Telephony ingress -> ASR -> Gateway / model reasoning -> TTS -> outbound audio`

### Syndicate
`Frontend -> app/backend -> database -> auth/contact flow -> listing storage`

### Studio
`Frontend -> backend/API -> model/tool routing -> storage/state`

### MCP Fabric
`Client -> MCP router -> connected tools / services -> response layer`

> Rule: each major product gets a one-line chain like this.

---

## 8. Failure Map

| Component | If It Fails | User Impact | Internal Impact | Temporary Workaround | Permanent Fix Path |
|---|---|---|---|---|---|
| L40S-180 |  |  |  | Route to backup model |  |
| Gateway |  |  |  | Direct endpoint fallback |  |
| ASR |  |  |  | Disable voice input |  |
| TTS |  |  |  | Text-only mode |  |
| Redis / Valkey |  |  |  | Degraded memory / queues |  |
| Postgres |  |  |  | Read-only / fail mode |  |
| Syndicate frontend |  |  |  | Maintenance page |  |

---

## 9. Change Log

| Date | Component | Change | Why | Risk | Rolled Back? | Notes |
|---|---|---|---|---|---|---|
| 2026-03-19 | L40S-180 | Set primary model to Mistral-Small-4-119B-2603 | Better operator performance | Medium | No | Previous model kept as backup |
|  |  |  |  |  |  |  |

> Rule: if you change infra, write one line. Your future self is a stranger. Leave him notes.

---

## 10. Operator Notes / Known Unknowns

### Things That Need Verification
- [ ] Exact node hosting Victor / OpenCall
- [ ] Exact backing services for Syndicate
- [ ] Exact deployment target for Studio
- [ ] Exact current service map for MCP Fabric
- [ ] Current live routing for public domains
- [ ] Exact favicon/logo asset status by product

### Known Gaps
- Sales pipeline not fully systematized
- Outbound prospect list not yet formalized
- Ad/audio alignment incomplete
- Some service ownership still implicit rather than documented

---

## 11. On-Prem Readiness Map

| Service / Node | On-Prem Candidate | Why Move | Blockers | Hardware Target | Priority |
|---|---|---|---|---|---|
| Voice stack | Yes | latency / cost / control | networking / telephony reliability | local GPU + CPU | High |
| Primary inference | Yes eventually | sovereignty / margin | power / cooling / capex | rack GPU node | High |
| State services | Possibly | control / compliance | HA complexity | server-grade CPU + SSD | Medium |
| Syndicate | Maybe later | cost control | lower priority | VPS / local hybrid | Low |

---

## 12. Sales Execution Board

### Offer #1: Voice Agents
- **Who it is for:**
- **Core problem solved:**
- **What buyer gets in 30 days:**
- **Starting price:**
- **Setup fee:**
- **Monthly recurring:**
- **Proof asset / demo:**
- **Main objection:**
- **Answer to objection:**

### Offer #2: AI Agent Deployments
- **Who it is for:**
- **Core problem solved:**
- **What buyer gets in 30 days:**
- **Starting price:**
- **Setup fee:**
- **Monthly recurring:**
- **Proof asset / demo:**
- **Main objection:**
- **Answer to objection:**

### Offer #3: Sovereign Inference / Private AI Stack
- **Who it is for:**
- **Core problem solved:**
- **What buyer gets in 30 days:**
- **Starting price:**
- **Setup fee:**
- **Monthly recurring:**
- **Proof asset / demo:**
- **Main objection:**
- **Answer to objection:**

---

## 13. Outbound Pipeline

### First 25 Prospects
| Company / Person | Segment | Why They Fit | Offer | Contact Method | Status | Next Step | Follow-Up Date |
|---|---|---|---|---|---|---|---|
|  |  |  |  |  | Not Contacted |  |  |
|  |  |  |  |  | Not Contacted |  |  |

### Outreach Script Status
- [ ] Voice agent cold DM written
- [ ] Voice agent cold email written
- [ ] Voice agent landing page live
- [ ] Demo video clipped
- [ ] Calendly / booking link ready
- [ ] Pricing sheet ready
- [ ] Case study template ready

---

## 14. Ads / Creative Operations

### Ad Pipeline
- Remotion engine: Ready / Not Ready
- Audio alignment: Pending / Done
- Landing page target:
- CTA:
- Offer:
- Audience:
- Budget:
- Channel:
- Status:

### Creative Asset Checklist
- [ ] Logo set
- [ ] Favicon
- [ ] Voiceover aligned
- [ ] Captions checked
- [ ] CTA screen
- [ ] UTM links
- [ ] Booking path tested

---

## 15. Hiring Trigger Board

### Hire Only When
- Revenue hits: $____ MRR
- Pipeline exceeds: ____ active deals
- Support burden exceeds: ____ hrs/week
- Delivery backlog exceeds: ____ days

### First 5 Hires / Contractors
1. Sales operator / appointment setter
2. Frontend / UX cleanup contractor
3. DevOps / infra support
4. Customer onboarding / support
5. Content / ad ops editor

---

## 16. Weekly Review Template

### Wins
-
-
-

### Breakages
-
-
-

### Revenue Progress
-
-
-

### Infra Changes
-
-
-

### Next Week Focus
-
-
-

---

## 17. Rules of Use

1. Do not store secrets here.
2. Every node must have a role.
3. Every domain must map to a product and node.
4. Every model must have a purpose.
5. Every infra change gets one line in changelog.
6. Every sales effort gets tracked like engineering work.
7. If it exists and matters, it gets written down.
