Yep. `curl` has **a stupid number of flags**, so “all of them” is man-page territory, not human territory. The useful move is a **founder-grade cheat sheet**: the flags you’ll actually use, plus copy-paste templates for your OpenAI-compatible endpoint.

## Core `curl` flags you’ll actually care about
postgresql://litellm_admin:litellm_admin_2026_infra@100.87.16.38:5432/litellm_db
sk-aether-sovereign-master-key-2026
➜  ~ export AETHER_BASE="https://api.aetherpro.tech/v1"
export AETHER_KEY="sk-aether-sovereign-master-key-2026"
### Request method / body

```bash
-X GET         # Force GET
-X POST        # Force POST
-X PUT         # Force PUT
-X PATCH       # Force PATCH
-X DELETE      # Force DELETE
-d '...'       # Send request body data
--data '...'   # Same idea as -d
--data-binary @file.json   # Send raw file contents as body
```

### Headers / auth

```bash
-H 'Header: value'         # Add a header
-u user:pass               # Basic auth
--oauth2-bearer TOKEN      # Bearer token shortcut (not as common for custom APIs)
```

### Output / debugging

```bash
-s              # Silent mode
-S              # Show errors even with -s
-v              # Verbose request/response details
-i              # Include response headers in output
-I              # HEAD request only
-o file.txt     # Save response body to file
-D headers.txt  # Save response headers to file
-w '...'        # Custom output formatting (status, timing, etc.)
```

### Redirects / TLS / networking

```bash
-L              # Follow redirects
-k              # Ignore TLS cert verification (dev only, don't get cute in prod)
--http1.1       # Force HTTP/1.1
--http2         # Force HTTP/2
--connect-timeout 10
--max-time 60
```

### URL / query handling

```bash
-G              # Turn -d into query params on GET
--url 'https://...'
```

### Handy combos

```bash
-sS             # Silent, but still show errors
-sSL            # Silent, show errors, follow redirects
```

---

## The flags you mentioned

You said stuff like `curl IS` / `IA`.

That’s usually just **stacked short flags**:

```bash
curl -I -s ...
curl -i -A 'Mozilla/5.0' ...
```

Examples:

```bash
curl -Is https://example.com
```

Means:

* `-I` = HEAD only
* `-s` = silent

```bash
curl -iA 'MyClient/1.0' https://example.com
```

Means:

* `-i` = include response headers
* `-A` = User-Agent

### Common short flags people mash together

```bash
-A 'Name'       # User-Agent
-b cookie.txt   # Send cookies
-c cookie.txt   # Save cookies
-e URL          # Referer
-f              # Fail on HTTP errors
-i              # Include response headers
-I              # HEAD only
-k              # Insecure TLS
-L              # Follow redirects
-o file         # Output file
-O              # Save using remote filename
-s              # Silent
-S              # Show errors
-u user:pass    # Basic auth
-v              # Verbose
-w '...'        # Write formatted stats
```

---

# Your API: reusable setup

For your OpenAI-compatible endpoint, I’d do this once per shell:

```bash
export AETHER_BASE="https://api.aetherpro.tech/v1"
export AETHER_KEY="your_api_key_here"
```

Then your headers become reusable.

---

# 1) List models

```bash
curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json"
```

### With pretty printing via `jq`

```bash
curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" | jq
```

### With status code + timing

```bash
curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -w "\n\nHTTP %{http_code} | total %{time_total}s\n"
```

### With verbose debugging

```bash
curl -v "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json"
```

---

# 2) Basic chat completion

This is the standard OpenAI-compatible shape.

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "$MODEL",
    "messages": [
      {"role": "system", "content": "You are a concise assistant."},
      {"role": "user", "content": "Give me a one-sentence summary of what this model is good at."}
    ],
    "temperature": 0.7
  }' | jq
```

---

# 3) Same thing, but minimal

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "$MODEL",
    "messages": [
      {"role": "user", "content": "Hello. Respond in one sentence."}
    ]
  }' | jq
```

---

# 4) Test two models quickly

Swap model names and compare outputs.

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minicpm-v",
    "messages": [
      {"role": "user", "content": "Write one short paragraph explaining your strengths."}
    ],
    "temperature": 0.3
  }' | jq
```

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "model-two",
    "messages": [
      {"role": "user", "content": "Write one short paragraph explaining your strengths."}
    ],
    "temperature": 0.3
  }' | jq
```

---

# 5) Multi-turn chat completion

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "your-model-name",
    "messages": [
      {"role": "system", "content": "You are a senior software architect."},
      {"role": "user", "content": "I have an OpenAI-compatible gateway."},
      {"role": "assistant", "content": "Understood. What would you like to test?"},
      {"role": "user", "content": "Explain how to validate that chat completions are working end-to-end."}
    ],
    "temperature": 0.2
  }' | jq
```

---

# 6) JSON mode style request

Only works if your backend/model supports it.

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "your-model-name",
    "messages": [
      {"role": "user", "content": "Return a JSON object with keys status, summary, and confidence."}
    ],
    "response_format": {
      "type": "json_object"
    },
    "temperature": 0
  }' | jq
```

---

# 7) Streaming chat completion

If your endpoint supports SSE streaming.

```bash
curl -N "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "your-model-name",
    "messages": [
      {"role": "user", "content": "Write a short poem about distributed systems."}
    ],
    "stream": true
  }'
```

Notes:

* `-N` disables buffering so chunks show live
* if your server streams properly, you’ll see `data:` lines

---

# 8) Tool call example

This is the **OpenAI-compatible tools format**. Whether the model actually uses it depends on model support and gateway behavior.

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "your-tool-capable-model",
    "messages": [
      {
        "role": "user",
        "content": "What is the weather in Indianapolis right now?"
      }
    ],
    "tools": [
      {
        "type": "function",
        "function": {
          "name": "get_weather",
          "description": "Get current weather for a city",
          "parameters": {
            "type": "object",
            "properties": {
              "city": {
                "type": "string",
                "description": "City name"
              }
            },
            "required": ["city"]
          }
        }
      }
    ],
    "tool_choice": "auto",
    "temperature": 0
  }' | jq
```

If the model chooses the tool, you’ll usually get something like:

```json
"tool_calls": [
  {
    "id": "call_123",
    "type": "function",
    "function": {
      "name": "get_weather",
      "arguments": "{\"city\":\"Indianapolis\"}"
    }
  }
]
```

---

# 9) Tool call follow-up example

After your app runs the tool, you send the tool result back in the next request.

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "your-tool-capable-model",
    "messages": [
      {
        "role": "user",
        "content": "What is the weather in Indianapolis right now?"
      },
      {
        "role": "assistant",
        "tool_calls": [
          {
            "id": "call_123",
            "type": "function",
            "function": {
              "name": "get_weather",
              "arguments": "{\"city\":\"Indianapolis\"}"
            }
          }
        ]
      },
      {
        "role": "tool",
        "tool_call_id": "call_123",
        "content": "{\"city\":\"Indianapolis\",\"temperature_f\":58,\"condition\":\"Cloudy\"}"
      }
    ],
    "temperature": 0
  }' | jq
```

That’s the full loop pattern.

---

# 10) Save request body in a file instead of inline JSON

This is cleaner once you start testing a lot.

## `chat.json`

```json
{
  "model": "your-model-name",
  "messages": [
    {"role": "system", "content": "You are concise."},
    {"role": "user", "content": "Explain your capabilities in two sentences."}
  ],
  "temperature": 0.4
}
```

Then:

```bash
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  --data-binary @chat.json | jq
```

This is the sane-person way.

---

# 11) One-liner templates you can stash in `.files`

## models.sh

```bash
#!/usr/bin/env bash
curl -sS "https://api.aetherpro.tech/v1/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" | jq
```

## chat.sh

```bash
#!/usr/bin/env bash

MODEL="${1:-your-model-name}"
PROMPT="${2:-Say hello in one sentence.}"

curl -sS "https://api.aetherpro.tech/v1/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"$MODEL\",
    \"messages\": [
      {\"role\": \"user\", \"content\": \"$PROMPT\"}
    ]
  }" | jq
```

Usage:

```bash
chmod +x models.sh chat.sh
export AETHER_KEY="your_api_key_here"

./models.sh
./chat.sh qwen3 "Tell me what you are best at."
```

---

# 12) Best quick debug commands

### Just see headers

```bash
curl -I -H "Authorization: Bearer $AETHER_KEY" \
  "https://api.aetherpro.tech/v1/models"
```

### Full verbose

```bash
curl -v "https://api.aetherpro.tech/v1/models" \
  -H "Authorization: Bearer $AETHER_KEY"
```

### Include headers + body

```bash
curl -i "https://api.aetherpro.tech/v1/models" \
  -H "Authorization: Bearer $AETHER_KEY"
```

### Fail hard on 4xx/5xx

```bash
curl -fsS "https://api.aetherpro.tech/v1/models" \
  -H "Authorization: Bearer $AETHER_KEY" | jq
```

That one is good in scripts.

---

# 13) My recommended tiny cheat sheet for your setup

If you save only a few, save these:

```bash
# list models
curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" | jq

# basic chat completion
curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      {"role": "user", "content": "PROMPT_HERE"}
    ]
  }' | jq

# streaming
curl -N "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      {"role": "user", "content": "PROMPT_HERE"}
    ],
    "stream": true
  }'

# verbose debug
curl -v "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY"
```

---

# 14) Tiny sanity note

If your gateway is **OpenAI-compatible**, `/v1/chat/completions` is the old faithful.

If you’ve also implemented `/v1/responses`, that’s a separate family and slightly different payload shape. For quick gateway testing, **chat completions is the least annoying place to start**. Less mystery, fewer gremlins.

If you want, I can turn this into a **single paste-ready `curl_cheatsheet.md` plus a `test-model.sh` script** built specifically for `api.aetherpro.tech`.

