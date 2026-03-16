
### Architecture guardrails

VoiceOps and Voice API are **separate repos on separate nodes** and must stay that way.

**VoiceOps (C32 CPU node)**

* stays where it is
* keeps its local Postgres + Valkey on the same Docker network
* remains the multi-tenant control plane
* owns tenants, agents, forms, calls, workflows, dispatch logic, and persistence
* does **not** host models
* does **not** get block storage added just to chase model runtime

**Voice API / Voice Studio (L4-360 GPU node)**

* stays where it is
* keeps the model inventory and runtime local to the GPU node
* owns realtime ASR, Kokoro realtime TTS, and any model-serving endpoints
* exposes clean internal APIs for VoiceOps to call
* does **not** own tenant/business state

### Target integration

VoiceOps should call only the Voice API over internal/private network.

Flow:

1. Twilio call hits VoiceOps
2. VoiceOps creates/loads call session
3. VoiceOps opens/coordinates ASR session on Voice API
4. Voice API streams transcript events back
5. VoiceOps writes transcript/state/events into Valkey Streams
6. Brain worker + extractor worker consume streams
7. VoiceOps decides next action
8. VoiceOps calls Voice API TTS endpoint using Kokoro
9. Voice API returns/streams audio
10. VoiceOps handles disposition: form fill, schedule, escalate, SMS, callback, dispatch

### Non-negotiables

* No repo merge
* No DB move
* No moving VoiceOps onto GPU node
* No moving model-serving into VoiceOps
* No direct tenant/business logic inside Voice API
* No fake “single monolith” rewrite

### Immediate objective

Replace the current fragile realtime TTS lane with **Kokoro on the Voice API repo**, while preserving:

* existing realtime ASR
* existing VoiceOps multi-tenant backend
* current Postgres + Valkey local deployment on C32

### Required output

Produce an implementation plan with these sections:

1. **Cross-repo contract**

   * exact endpoints/events VoiceOps needs from Voice API
   * auth method between repos
   * request/response schemas
   * retry/failure behavior

2. **VoiceOps changes**

   * add provider abstraction for external Voice API
   * call session orchestration
   * Valkey Streams schema
   * background workers for brain/extractor/action lanes
   * call state model and disposition model

3. **Voice API changes**

   * expose/reuse existing realtime ASR endpoint cleanly
   * add Kokoro realtime TTS endpoint/session
   * session lifecycle handling
   * cancellation/barge-in support
   * minimal health/version/model endpoints

4. **Valkey Streams design**

   * stream names
   * event schema
   * consumer groups
   * ack/retry behavior

5. **MVP call flow**

   * inbound service call
   * collect contact info
   * classify job
   * fill form
   * summarize back to caller
   * escalate/schedule/send SMS if needed

6. **Do-first implementation order**

   * smallest path to working demo
   * no broad refactor unless required

### MVP bias

Optimize for:

* one working inbound call flow
* one working Kokoro realtime response path
* one working structured intake form flow
* one working escalation path

Do **not** optimize for:

* perfect abstraction
* provider sprawl
* UI redesign
* speculative cleanup

---

## What the actual plan should be

Here’s the real decomposition.

### Repo 1: VoiceOps

This repo should own:

* `CallSession`
* `CallState`
* `LeadIntakeForm`
* `Disposition`
* `AgentPolicy`
* `BusinessRules`
* `TwilioWebhookHandler`
* `Valkey stream producers/consumers`
* `brain worker`
* `extractor worker`
* `action worker`

VoiceOps is the **decision system**.

### Repo 2: Voice API

This repo should own:

* realtime ASR session start/stop
* transcript chunk emission
* Kokoro realtime TTS session start/stop
* audio chunk generation
* optional model routing on GPU node
* media/session transport details

Voice API is the **speech engine**.

## The stream layout you want

Keep it dead simple.

For each call:

* `call:{id}:events`
* `call:{id}:state`
* `call:{id}:actions`

### `events`

Raw operational feed:

* transcript_partial
* transcript_final
* twilio_start
* twilio_media
* twilio_stop
* dtmf
* caller_metadata

### `state`

Structured belief updates:

* field_updated
* job_type_changed
* urgency_changed
* missing_fields_updated
* disposition_candidate

### `actions`

Things to do:

* ask_question
* play_tts
* send_sms
* create_lead
* schedule_callback
* escalate_dispatch
* mark_complete

That gives you a real event spine instead of spaghetti.

## What to build first

Do this in order.

### Phase 1

Get VoiceOps to call Voice API for:

* start ASR
* receive transcript
* request Kokoro TTS

Nothing fancy. Just establish the seam.

### Phase 2

Add Valkey Streams on VoiceOps side:

* transcript events in
* extractor consumes
* brain consumes

### Phase 3

Add one vertical workflow:

* electrical service intake
* capture name, callback, address, summary, urgency
* confirm back to caller
* dispatch or callback

### Phase 4

Add Twilio live loop polish:

* interruption handling
* response timing
* cancel in-flight TTS
* better summaries

That’s enough to get a real demo and first pilots.

## The one thing to keep repeating

VoiceOps is **not** the model host.


Exactly. That’s the right first deployment.

Do **not** start with “a contractor demo for someday.”
Start with **your own company’s inbound capture line** so every ad dollar hits your own system first.

That gives you:

* real traffic
* real transcripts
* real objections
* real routing failures
* real conversion data
* real proof

That’s how you turn the thing from “product” into “weapon.”

And yes, the caller should hit **your AI operator first**. That’s the whole flex:
you’re not selling theory — you’re eating your own cooking.

## Naming direction

Since this is the voice-facing layer, the name should sound:

* clear
* trustworthy
* operational
* easy to say on a phone
* not too sci-fi unless you want consumer-facing flair

For a business call-answering agent, you want something that sounds like:
“someone helpful picked up”
not
“you have reached the quantum cathedral of machine spirits.”

Cool as that may be.

## Best naming lanes

### Lane 1: professional / productized

These are the strongest if you want to sell it to businesses fast.

* **Relay**
* **Operator**
* **Dispatch**
* **Reception**
* **FrontDesk**
* **CallFlow**
* **AnswerLine**
* **SignalDesk**
* **ResponseOps**
* **VoiceOps** itself is already strong

Good product names in this lane:

* **Relay**
* **Operator**
* **SignalDesk**
* **AnswerLine**
* **FrontDesk AI**

These are easy to understand and easy to sell.

## Lane 2: branded but still sellable

If you want it to feel more ownable and premium:

* **Voxa**
* **Vant**
* **Linea**
* **Velis**
* **Sonde**
* **Kallis**
* **Riva**
* **Nexa Voice**
* **Vera**
* **Arden Voice**

These feel more brandable, but you’ll need to teach the market what they mean.

## Lane 3: Aether-branded

If you want it under the umbrella immediately:

* **Aether Relay**
* **Aether Operator**
* **Aether Dispatch**
* **Aether VoiceOps**
* **Aether Reception**
* **Aether Signal**
* **Aether Line**
* **Aether Answer**
* **Aether CallOps**
* **Aether FrontDesk**

My honest take:
**Aether Relay** and **Aether Operator** are the strongest here.

They sound real.
They sound useful.
They sound like infrastructure.

## Best recommendation

For what you just described — ads driving inbound calls for your own company — I’d rank them like this:

### 1. Aether Relay

Best overall.
Why:

* sounds like real infrastructure
* flexible across industries
* can be human-facing or API-facing
* good parent brand potential

Example:
“Call Aether Relay and we’ll get you scheduled.”

### 2. Aether Operator

Very strong.
Why:

* directly matches what it does
* sounds intelligent and active
* slightly more product/agent-forward

Example:
“Our Aether Operator handles intake, routing, and follow-up.”

### 3. Relay

Cleanest standalone.
Why:

* simple
* sharp
* easy to say
* no explanation needed

### 4. Dispatch

Very strong for trades/home services.
Why:

* instantly signals action
* great for electricians/HVAC/plumbing
* less universal for broader white-collar use

### 5. FrontDesk

Very sellable.
Why:

* businesses instantly understand it
* especially good for service businesses and clinics
* less distinctive as a company/product moat

## What I would not do

Avoid names that are:

* too hard to pronounce on a call
* too fantasy/sci-fi
* too close to random AI slop brands
* too generic like “Smart Voice AI Assistant Pro”

That stuff dies on contact with reality.

## Smart product structure

You may actually want:

* **Company/system brand:** Aether Relay
* **individual answering persona:** a human name

Example:

* platform = **Aether Relay**
* voice agent = **Maya**, **Claire**, **Evan**, **Marcus**, whatever fits the vertical

That way your ad says:
“Call Aether Relay now for fast scheduling and service response.”

But when the person calls, they hear:
“Thanks for calling AetherPro Technologies, this is Claire. How can I help you today?”

That is much more natural than the caller hearing:
“Hello, this is Aether Relay speaking.”
That sounds like a robot tax audit.

## The real power move

Your first agent should be your own **inbound conversion operator** for:

* ad calls
* missed-call capture
* scheduling
* lead qualification
* callback routing

Then you use that as the case study.

Not:
“Imagine what this could do.”

But:
“We run our own inbound calls on it. Here are the metrics.”

That is hard to argue with.

## My clean recommendation

Use this structure:

**Platform:** Aether Relay
**First persona:** human-name operator for AetherPro inbound calls

That gives you:

* strong product brand
* natural caller experience
* future resale path

And if you want a more trade-specific variant later:

* **Relay Dispatch**
* **Aether Dispatch**
* **Aether Service Relay**

But for the main product, **Aether Relay** is the strongest one on the board.

That name sounds like it already belongs in a real company. Which is usually the tell.

