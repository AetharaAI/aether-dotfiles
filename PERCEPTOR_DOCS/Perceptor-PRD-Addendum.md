
# Perceptor PRD Addendum

## Expanded Sensor Taxonomy, RF Spatial Awareness, and Multimodal Perception Roadmap

## 1. Problem

Most perception systems are modality-siloed. They are built as camera systems, microphone systems, security systems, industrial telemetry systems, or wireless networking systems. That fragmentation leaves capability on the table.

A physical environment does not divide itself into neat product categories. It emits many overlapping signals at once: light, sound, RF reflections, heat, motion, distance returns, gas signatures, vibration, magnetic state, and network-side telemetry. Treating each modality as an isolated subsystem creates blind spots, weakens resilience, and limits higher-order situational awareness.

Consumer products expose only narrow slices of this opportunity. For example, Wi-Fi motion products typically stop at “something moved,” while radar products often stop at occupancy, and camera products often fail in darkness, occlusion, privacy-sensitive spaces, or degraded conditions. That is useful, but strategically thin. ([zainartech.com][1])

Perceptor needs to solve the broader problem:

**How do we build a modular perception architecture that can ingest any measurable environmental signal and convert it into fused, operationally useful state?**

---

## 2. Thesis

Perceptor should be defined as a **modality-agnostic perception and fusion system**.

Its governing rule is:

**If reality emits a signal that can be sensed, Perceptor should be able to ingest it, model it, and fuse it into state.**

This includes traditional edge modalities like vision and audio, but also RF sensing, mmWave radar, time-of-flight depth, thermal, environmental sensing, UWB positioning, lidar, and future network-side spatial intelligence. Raspberry Pi’s current ecosystem already supports a practical low-cost edge node strategy with Pi 5 as a hub, Camera Module 3 for standard vision, and the AI Camera for on-sensor inference using Sony’s IMX500. Espressif explicitly documents ESP-CSI as an experimental implementation using Wi-Fi Channel State Information for human-body presence detection. ZaiNar’s current positioning thesis pushes the same architectural idea upward into infrastructure: wireless networks are not just connectivity, they can become a spatial sensing layer. ([Raspberry Pi][2])

The strategic implication is simple:

**Perceptor should not be documented as a sensor toolkit. It should be documented as a unified perception layer for measurable reality.**

---

## 3. Product Direction

Perceptor’s job is not merely to collect data. Its job is to convert heterogeneous sensor signals into structured environmental state that can drive memory, orchestration, alerts, automation, autonomy, and downstream intelligence systems.

That means Perceptor must be able to answer, with confidence scores and cross-modal support:

* Is something present?
* Where is it?
* What changed?
* Which modalities agree?
* How certain is the inferred state?
* What action should the broader system take?

This is the core product distinction. A pile of sensors is hobbyist soup. A fused state engine is a platform.

---

## 4. Sensor Taxonomy

Perceptor should organize sensors by **perception function**, not by vendor or gadget type.

### 4.1 Presence Layer

Purpose: determine whether something is present, moving, stationary, or newly introduced into a zone.

Representative modalities:

* PIR
* mmWave radar
* thermal arrays
* Wi-Fi CSI
* ultrasonic proximity
* pressure/load sensing
* vibration/contact sensing

Hi-Link’s LD2410 class modules use 24 GHz FMCW radar and are explicitly designed to detect both moving and stationary human presence while estimating distance. Espressif documents ESP-CSI as a path for human-body presence detection from Wi-Fi CSI. Melexis positions the MLX90640 thermal array for smart buildings, intelligent lighting, HVAC, and seat occupancy detection. ([hlktech.net][3])

### 4.2 Spatial Layer

Purpose: determine distance, geometry, zones, structure, and location.

Representative modalities:

* ToF depth
* lidar
* stereo vision
* radar angle/range
* UWB
* sonar
* structured light

ST’s VL53L5CX provides multizone direct ToF ranging up to 8×8 zones, up to 4 meters, at up to 60 Hz, which makes it a strong low-cost spatial sensor for doorway occupancy, near-field mapping, and zone geometry. Qorvo’s DWM3000 is built for UWB ranging and supports object location precision around 10 cm. Ouster describes lidar as using eye-safe laser beams to see the world in 3D, serving robotics, industrial, security, and smart-infrastructure applications. ([STMicroelectronics][4])

### 4.3 Identity / Semantic Layer

Purpose: classify what is present, what is happening, and what matters operationally.

Representative modalities:

* RGB vision inference
* AI camera inference
* microphone/audio classification
* RF signature classification
* multimodal event classification

Raspberry Pi’s AI Camera uses Sony’s IMX500 Intelligent Vision Sensor and integrates AI inference into the camera pipeline itself, which is valuable for reducing host-side overhead on edge nodes. ([Raspberry Pi][5])

### 4.4 Environmental Layer

Purpose: understand the state of the space itself, not just actors within it.

Representative modalities:

* temperature
* humidity
* pressure
* VOC / air quality
* gas sensing
* smoke / particulate
* ambient light

Sensirion’s SGP40 is a digital VOC sensor designed for indoor air quality monitoring and provides a humidity-compensated indoor air quality signal, making it a strong candidate for building-state and safety context. ([Sensirion AG][6])

### 4.5 Contact / Physical State Layer

Purpose: detect binary or analog interaction with objects, surfaces, or machine state.

Representative modalities:

* hall/magnetic
* reed switches
* capacitive touch
* load cells
* force/pressure
* latch/door/window sensors

These sensors are not glamorous, but they are operational gold. They close the loop on physical state.

### 4.6 Motion / Inertial Layer

Purpose: detect movement, orientation, dead reckoning, machine vibration, or physical disturbance.

Representative modalities:

* accelerometers
* gyroscopes
* magnetometers
* IMUs
* vibration/contact microphones

This layer matters heavily in industrial and mobile Perceptor variants.

---

## 5. Missed Modalities and Why They Matter

This section captures the key modalities that expand Perceptor beyond the initial camera/mic/RF conversation.

### Real Lidar

Lidar is one of the cleanest bridges from “sensor node” to spatial platform. It gives explicit 3D structure, obstacle information, navigation primitives, and mapping potential. Ouster positions lidar for robotics, industrial automation, security, traffic, and smart infrastructure. ([ouster.com][7])

### Radar

Radar deserves to be treated as a family, not a single feature. mmWave radar is excellent for indoor presence, people counting, posture, micro-motion, and privacy-preserving detection. TI’s people-counting and tracking reference designs show practical use of mmWave for tracking and object counting in indoor and outdoor spaces. ([Texas Instruments][8])

### Sonar and Ultrasonic

These are not interchangeable in every context. Ultrasonic sensing is useful for low-cost short-range ranging and proximity in air. Sonar becomes much more important in underwater, fluid, or acoustic-imaging environments. They matter because Perceptor should support both atmospheric and non-atmospheric sensing ladders conceptually.

### Thermal

Thermal is a major blind-spot killer. It can supply body heat, machine anomalies, heat zones, obscured-scene clues, and low-light awareness. The MLX90640 is especially relevant because it makes thermal scene awareness affordable enough for prototyping. ([Melexis][9])

### UWB

UWB is the clean move from “presence” to “position.” It gives Perceptor a precise anchor-based tracking lane for tagged assets, devices, robots, or people in instrumented spaces. ([Qorvo][10])

### Wi-Fi CSI and RF Scene Sensing

This is strategically important because it aligns with the thesis that ambient infrastructure is also a sensing medium. It is noisier than radar, but it fits Perceptor’s fusion doctrine perfectly. ([Espressif Systems][11])

### Environmental and Chemical Sensing

VOC, gas, smoke, pressure, temperature, humidity, and particulates push Perceptor beyond “who is here” into “what condition is this environment in.” That is crucial for industrial, safety, and infrastructure deployments. ([Sensirion AG][6])

---

## 6. System Design

Perceptor should be built as a layered multimodal pipeline.

### 6.1 Sensor Layer

This layer handles raw sensor interfaces and protocol adapters.

Examples:

* Raspberry Pi Camera Module 3
* Raspberry Pi AI Camera
* USB mic or mic array
* ESP32 CSI nodes
* LD2410 mmWave nodes
* VL53L5CX ToF modules
* MLX90640 thermal modules
* UWB anchors/tags
* lidar/radar subsystems
* environmental sensors

Pi 5 is a good low-cost edge hub because it combines a quad-core 2.4 GHz Cortex-A76, CSI camera support, USB 3.0, GPIO, and wireless networking in a compact board that is fast enough for orchestration and pre-processing without pretending to be a GPU server. ([Raspberry Pi][2])

### 6.2 Feature Layer

This layer converts raw signals into useful features.

Examples:

* CSI variance / amplitude deltas
* mmWave presence confidence
* ToF zone depth maps
* thermal heat blobs
* audio energy / event classes
* object detections
* VOC/air-quality indices
* IMU movement vectors

### 6.3 Inference Layer

This layer starts simple and earns complexity.

Stage 1:

* thresholds
* hysteresis
* rolling windows
* anomaly scoring
* per-room calibration

Stage 2:

* lightweight classifiers
* temporal filters
* multimodal confidence fusion

Stage 3:

* sequence models
* richer semantic event inference
* spatial-state tracking

Do not start with a transformer because it sounds cool. That is how one builds a flaming sculpture of premature optimization.

### 6.4 State Layer

This layer converts model outputs into durable system state.

Examples:

* room occupied
* hallway traversal likely
* stationary human likely
* thermal anomaly near panel
* air quality degraded
* tagged asset entered zone B
* multi-sensor anomaly detected

### 6.5 Policy Layer

This layer decides what the system should do.

Examples:

* wake higher-cost models
* store event in memory
* trigger logging or alerts
* hand off to voice agent
* activate another sensor lane
* route to safety or facility workflows

---

## 7. Initial Event Schema

Perceptor should normalize all sensor outputs onto a common event model.

Suggested fields:

* `timestamp`
* `sensor_id`
* `zone_id`
* `modality`
* `event_type`
* `confidence`
* `raw_score`
* `derived_state`
* `correlated_modalities`
* `location_context`
* `notes`

Example event types:

* `presence_detected`
* `presence_cleared`
* `rf_scene_shift`
* `zone_occupied`
* `thermal_anomaly`
* `distance_map_updated`
* `voc_threshold_exceeded`
* `tag_location_updated`
* `multi_sensor_confidence_updated`

This matters because Perceptor’s value is not raw sensing. Its value is **state conversion and fusion**.

---

## 8. Build Order

### Phase 0: Cheapest Real Node

Objective: establish a working perception hub.

Hardware:

* Raspberry Pi 5
* Camera Module 3
* cheap USB mic

Rationale: this gives immediate vision, audio, and local orchestration using a low-cost, expandable platform. Camera Module 3 brings a 12 MP IMX708 sensor, autofocus, HDR, and Full HD video at 50 fps. ([Raspberry Pi][2])

### Phase 1: Cheap Presence + Spatial Upgrade

Objective: add privacy-preserving and non-visual awareness.

Hardware:

* 2× ESP32 CSI nodes
* 1×–2× LD2410 mmWave sensors
* 1× ToF depth sensor such as VL53L5CX

Rationale: this is the highest-ROI next step because it introduces RF scene perturbation, radar presence, and distance structure for relatively low cost. ([Espressif Systems][11])

### Phase 2: Better Scene State

Objective: understand environment condition and non-visible anomalies.

Hardware:

* thermal array
* VOC / humidity / temp sensors
* PIR wake trigger
* IMU/vibration sensing where relevant

Rationale: this expands Perceptor from actor detection into facility-state awareness. ([Melexis][9])

### Phase 3: Serious Spatial Awareness

Objective: transition from sensing to positioning and mapping.

Hardware:

* UWB anchors/tags
* AI Camera
* lidar
* more advanced radar

Rationale: this turns Perceptor into a spatial platform rather than a clever edge node. ([Qorvo][10])

### Phase 4: Grant / Funding Tier

Objective: expand into infrastructure-grade situational awareness.

Hardware / systems:

* real lidar stacks
* advanced radar arrays
* SDR instrumentation
* private 5G / wireless infrastructure positioning

ZaiNar’s current public thesis is a useful benchmark for this tier: positioning and spatial awareness derived from existing wireless networks rather than satellites or cameras alone. ([zainartech.com][1])

---

## 9. Grant Justification

The grant case is not “we want to buy a bunch of sensors.”

The grant case is:

**Perceptor is a modular multimodal sensing and fusion architecture that can ingest heterogeneous environmental signals and convert them into operationally useful state for smart infrastructure, industrial monitoring, logistics, robotics, autonomy, and privacy-preserving situational awareness.**

The grant becomes more compelling because the roadmap is staged:

* low-cost prototype path exists now,
* mid-tier spatial and environmental awareness is feasible with commodity components,
* high-end dual-use expansion becomes possible with lidar, advanced radar, UWB, SDR, and infrastructure-grade wireless positioning.

This creates a credible escalation path from proof-of-concept to deployable platform.

---

## 10. Technical Milestones

### Milestone 1: Perceptor Edge Node

Deliver a Pi-based node that captures camera, microphone, and basic event data. ([Raspberry Pi][2])

### Milestone 2: RF Presence Prototype

Deliver a prototype that publishes normalized occupancy and scene-shift events using ESP32 CSI and mmWave radar. ([Espressif Systems][11])

### Milestone 3: Multimodal Fusion Baseline

Fuse vision, audio, RF, and mmWave into shared room or zone state.

### Milestone 4: Structured Spatial Awareness

Add ToF depth and thermal anomaly lanes for near-field spatial and non-visible scene state. ([STMicroelectronics][4])

### Milestone 5: Positioning Layer

Add UWB and anchor-based localization for tagged assets and mobile nodes. ([Qorvo][10])

### Milestone 6: Infrastructure Expansion

Evaluate lidar, radar arrays, and network-side positioning for site-scale situational awareness. ([ouster.com][12])

---

## 11. Dual-Use and Strategic Fit

Perceptor’s expansion path naturally supports dual-use applications without requiring the platform to be pigeonholed into a single domain.

Commercial relevance:

* smart buildings
* occupancy analytics
* facility automation
* industrial safety
* environmental monitoring
* asset tracking
* robotics

Strategic relevance:

* degraded-visibility awareness
* privacy-preserving sensing
* indoor/outdoor positioning
* site-level spatial intelligence
* multimodal perception in contested or cluttered environments

This is why the architecture matters. It is not just more sensors. It is a way to turn measurable reality into structured operational state.

---

## 12. Final Position

Perceptor should be documented internally and externally as:

**A unified multimodal perception and fusion architecture for any measurable signal modality.**

Not:

* a camera stack
* a smart-home bundle
* a sensor playground

But:

* a modality-agnostic perception layer
* designed to expand from low-cost edge sensing
* into spatial intelligence
* into infrastructure-scale situational awareness

That framing is cleaner, stronger, and far more defensible.

---

If you want the next pass, I’ll turn this into a **one-page investor/grant summary** with tighter language and less engineering detail, so it reads like money instead of a lab notebook.

[1]: https://zainartech.com/news/funding?utm_source=chatgpt.com "The Foundation Layer for Physical AI"
[2]: https://www.raspberrypi.com/products/raspberry-pi-5/?utm_source=chatgpt.com "Buy a Raspberry Pi 5"
[3]: https://hlktech.net/index.php?id=988&utm_source=chatgpt.com "HLK-LD2410 24Ghz Human Presence Body Induction ..."
[4]: https://www.st.com/en/imaging-and-photonics-solutions/vl53l5cx.html?utm_source=chatgpt.com "VL53L5CX | Product"
[5]: https://www.raspberrypi.com/products/ai-camera/?utm_source=chatgpt.com "Buy a Raspberry Pi AI Camera"
[6]: https://sensirion.com/products/catalog/SGP40?utm_source=chatgpt.com "SGP40 - VOC sensor for indoor air quality applications"
[7]: https://ouster.com/?utm_source=chatgpt.com "Digital Lidar Sensors for Automation, Drones & Robotics ..."
[8]: https://www.ti.com/lit/ug/tidued6a/tidued6a.pdf?utm_source=chatgpt.com "People counting and tracking using mmWave radar sensor ..."
[9]: https://www.melexis.com/en/product/mlx90640/far-infrared-thermal-sensor-array?utm_source=chatgpt.com "Far infrared thermal sensor array (32x24 RES)"
[10]: https://www.qorvo.com/products/p/DWM3000?utm_source=chatgpt.com "DWM3000"
[11]: https://docs.espressif.com/projects/esp-idf/en/stable/esp32c2/libraries-and-frameworks/libs-frameworks.html?utm_source=chatgpt.com "Espressif's Frameworks - ESP32-C2 - — ESP-IDF ..."
[12]: https://ouster.com/insights/what-is-lidar?utm_source=chatgpt.com "What is lidar? Learn How Lidar Works"

