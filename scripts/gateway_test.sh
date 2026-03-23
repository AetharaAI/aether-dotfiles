#!/usr/bin/env bash
set -euo pipefail

# ===== env =====
export BASE_URL="${BASE_URL:-https://api.aetherpro.tech/v1}"
export API_KEY="${API_KEY:-}"

export MODEL_1="${MODEL_1:-mistral4-small}"
export MODEL_2="${MODEL_2:-qwen3.5-9b}"
export MODEL_3="${MODEL_3:-omnicoder}"

# ===== helpers =====
ts() { date +"%Y-%m-%d %H:%M:%S"; }

call_model() {
  local model="$1"
  local label="$2"
  local prompt="$3"
  local max_tokens="${4:-120}"
  local temperature="${5:-0.2}"

  echo
  echo "============================================================"
  echo "[$(ts)] MODEL=$model | TEST=$label"
  echo "PROMPT: $prompt"
  echo "------------------------------------------------------------"

  curl -sS "$BASE_URL/chat/completions" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer $API_KEY" \
    -d "{
      \"model\": \"$model\",
      \"messages\": [
        {\"role\": \"system\", \"content\": \"You are concise and precise.\"},
        {\"role\": \"user\", \"content\": \"$prompt\"}
      ],
      \"temperature\": $temperature,
      \"max_tokens\": $max_tokens,
      \"stream\": false
    }" | jq .
}

smoke_model() {
  local model="$1"
  call_model "$model" "smoke" "Reply with exactly: $model works" 24 0
}

# ===== preflight =====
if [[ -z "$API_KEY" ]]; then
  echo "[$(ts)] API_KEY is not set. Export a real gateway key before running this script." >&2
  exit 1
fi

echo "[$(ts)] Checking gateway model list..."
curl -sS "$BASE_URL/models" \
  -H "Authorization: Bearer $API_KEY" | jq .

# ===== round 1: smoke =====
smoke_model "$MODEL_1"
smoke_model "$MODEL_2"
smoke_model "$MODEL_3"

# ===== round 2: short reasoning =====
call_model "$MODEL_1" "reasoning-1" "In 2 sentences, explain why self-hosted inference matters." 100 0.2
call_model "$MODEL_2" "reasoning-1" "In 2 sentences, compare a 32k context model to a 128k context model for infra work." 120 0.2
call_model "$MODEL_3" "reasoning-1" "In 2 sentences, explain the tradeoff between bigger context and lower throughput." 120 0.2

# ===== round 3: structured output =====
call_model "$MODEL_1" "json-1" "Return valid JSON only with keys model, strength, weakness. Use short string values." 100 0
call_model "$MODEL_2" "json-1" "Return valid JSON only with keys route, latency_priority, reasoning_style." 100 0
call_model "$MODEL_3" "json-1" "Return valid JSON only with keys model, best_use, avoid_for." 100 0

# ===== round 4: practical code / ops =====
call_model "$MODEL_1" "ops-1" "Write a 5-line bash snippet that prints disk usage and GPU status." 180 0.1
call_model "$MODEL_2" "ops-1" "Write a Python function named healthcheck that returns a dict with keys gpu, api, redis." 180 0.1
call_model "$MODEL_3" "ops-1" "Write a 6-line docker compose troubleshooting checklist as bullet points." 180 0.1

# ===== round 5: opinionated bullets =====
call_model "$MODEL_1" "bullets-1" "Give me 3 bullet points on when 32k context is good enough." 140 0.2
call_model "$MODEL_2" "bullets-1" "Give me 3 bullet points on why gateway unification reduces operator error." 140 0.2
call_model "$MODEL_3" "bullets-1" "Give me 3 bullet points on when to prefer a smaller faster model over a bigger model." 140 0.2

echo
echo "[$(ts)] Gateway gauntlet complete."
