Status update:

The `poly` operator user is now working on all 3 GPU nodes over Tailscale SSH, with alias-based SSH confirmed.

Verified nodes:
- l4-360
- l40s-180
- l40s-90

Important correction:
Do NOT assume a single uniform `/mnt/AetherPro/models/{llm,vision,voice,audio}` layout across all nodes.
The storage topology is heterogeneous and must be modeled exactly.

Use this inventory approach:
Each node must support:
- confirmed paths
- known-root-but-unexpanded paths
- notes / semantic role labels

Current normalized storage facts:

l4-360
- /mnt/aetherpro top-level: cache, containers, hf-cache, lost+found, models
- /mnt/aetherpro/models top-level:
  - audio
  - cache
  - diffusion
  - embeddings
  - llm
  - redwatch
  - redwatchcyankiw
  - rerankers
  - vision
  - voice
- confirmed expansions:
  - audio/OpenMOSS-Team/{MOSS-Audio-Tokenizer,MOSS-SoundEffect,MOSS-TTS,MOSS-TTS-Realtime,MOSS-TTSD-v1.0,MOSS-VoiceGenerator}
  - audio/mistralai/Voxtral-Mini-4B-Realtime-2602
  - audio/Qwen/Qwen3-ASR-1.7B
  - audio/nvidia/music-flamingo-2601-hf
  - embeddings/bge-m3
  - rerankers/bge-reranker-v2-m3
  - llm/cyankiwi/MiniMax-M2.5-REAP-139B-A10B-AWQ-4bit
  - vision/cyankiwi/Qwen3.5-35B-A3B-AWQ-4bit
  - redwatchcyankiw/VulnLLM-R-7B-AWQ-8bit
- known but not fully expanded:
  - audio/Systran
  - audio/kokoro
  - audio/personaplex
  - audio/whisper
  - llm/Nanbeige
  - llm/prithivMLmods
  - redwatch
  - diffusion

l40s-180
- /mnt/aetherpro/models/vision/Qwen3-VL-30B-Thinking
- /mnt/aetherpro-extra1/models/vision/Qwen3.5-122B-A10B-AWQ-4bit
- /mnt/aetherpro-extra2/models/llm/Kimi-K2.5
- /mnt/aetherpro-extra1 also contains hf-cache and llms
- /mnt/aetherpro-extra2 also contains hf, pip_cache, uv_cache

l40s-90
- use the existing documented tree under:
  - ~/aether-model-node/control
  - /mnt/aetherpro/models
- confirmed documented branches include:
  - cyankiwi
  - llm
  - sensors
  - vision
  - voice
- run-model and litellm control paths already exist under ~/aether-model-node/control

Next task:
1. Create `inventory.yaml` that supports:
   - node name
   - host alias
   - ssh user
   - mounts
   - path status: confirmed | known_root_unexpanded | documented
   - semantic role tags for models (vision, audio, reranker, redwatch, etc.)
2. Create `operator-manifest.yaml` mapping safe actions to real paths on each node.
3. Do NOT generate fake-complete trees for unexpanded directories.
4. Mark unknown directories explicitly with TODO expansion fields.
5. Prepare scripts for:
   - gpu-status
   - disk-status
   - docker-ps
   - model-locate
   - model-download
   - compose-validate
   - stack-stop
   - stack-start
   - stack-health

Goal:
Polymorph should reason against a precise node inventory, not a guessed uniform filesystem.
