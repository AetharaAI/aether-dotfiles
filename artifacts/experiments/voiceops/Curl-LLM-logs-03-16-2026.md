➜  ~ export API_BASE="https://api.aetherpro.tech/v1"
export API_KEY="REDACTED_AETHER_MASTER_KEY"
➜  ~ curl -sS "${API_BASE}/models" \
  -H "Authorization: Bearer ${API_KEY}"
{"data":[{"id":"qwen3.5-35b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-122","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-9b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"omnicoder","object":"model","created":1677610602,"owned_by":"openai"},{"id":"devstral-123b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-2b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-9b-h","object":"model","created":1677610602,"owned_by":"openai"},{"id":"jan-code-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"nanbeige4-3b-thinking","object":"model","created":1677610602,"owned_by":"openai"},{"id":"minicpm-v","object":"model","created":1677610602,"owned_by":"openai"},{"id":"redqwen-vl","object":"model","created":1677610602,"owned_by":"openai"},{"id":"cisco-sec","object":"model","created":1677610602,"owned_by":"openai"},{"id":"vulnllm-r-7b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"phi-4-instruct","object":"model","created":1677610602,"owned_by":"openai"}],"object":"list"}%                                                             ➜  ~ curl -sS "${API_BASE}/models" \
  -H "Authorization: Bearer ${API_KEY}"  | jq -r
{
  "data": [
    {
      "id": "qwen3.5-35b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "qwen3.5-122",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "qwen3.5-9b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "omnicoder",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "devstral-123b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "qwen3.5-4b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "qwen3.5-2b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "qwen3.5-9b-h",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "jan-code-4b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "nanbeige4-3b-thinking",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "minicpm-v",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "redqwen-vl",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "cisco-sec",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "vulnllm-r-7b",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    },
    {
      "id": "phi-4-instruct",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    }
  ],
  "object": "list"
}
➜  ~ curl -sS "${API_BASE}/models" \export MODEL_1="qwen3.5-122"
export MODEL_2="omnicoder"
export MODEL_3="minicpm-v"

  -H "Authorization: Bearer ${API_KEY}"  | jq -r
{"error":{"message":"Authentication Error, No api key passed in.","type":"auth_error","param":"None","code":"401"}}curl: (6) Could not resolve host: export
curl: (6) Could not resolve host: MODEL_1=qwen3.5-122
zsh: command not found: -H
➜  ~ export MODEL_1="qwen3.5-122"
export MODEL_2="omnicoder"
export MODEL_3="minicpm-v"

➜  ~ curl -N -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_1}\",
    \"stream\": true,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_1 STREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model1_stream\"}
    ]
  }"
data: {"id":"chatcmpl-a0e0c41a7d28f037","created":1773706858,"model":"qwen3.5-122","object":"chat.completion.chunk","choices":[{"finish_reason":"length","index":0,"delta":{}}]}

data: [DONE]

➜  ~ curl -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_2}\",
    \"stream\": false,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_2 NONSTREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model2_nonstream\"}
    ]
  }"
{"id":"chatcmpl-ab4ed3c3eea584b0","created":1773706878,"model":"omnicoder","object":"chat.completion","choices":[{"finish_reason":"stop","index":0,"message":{"content":"ROUTE_OK MODEL_2 NONSTREAM","role":"assistant"}}],"usage":{"completion_tokens":8,"prompt_tokens":40,"total_tokens":48}}%                                      ➜  ~ curl -N -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_2}\",
    \"stream\": true,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_2 STREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model2_stream\"}
    ]
  }"
data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"ROUTE","role":"assistant"}}]}

data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"_OK"}}]}

data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":" MODEL"}}]}

data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"_"}}]}

data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"2"}}]}

data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":" STREAM"}}]}

data: {"id":"chatcmpl-b5b54868e9e42a83","created":1773706886,"model":"omnicoder","object":"chat.completion.chunk","choices":[{"finish_reason":"stop","index":0,"delta":{}}]}

data: [DONE]

➜  ~ curl -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_3}\",
    \"stream\": false,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_3 NONSTREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model3_nonstream\"}
    ]
  }"
{"error":{"message":"litellm.AuthenticationError: AuthenticationError: OpenAIException - Error code: 401 - {'error': 'Unauthorized'}. Received Model Group=minicpm-v\nAvailable Model Group Fallbacks=None","type":null,"param":null,"code":"401"}}%                                                                                   ➜  ~ curl -N -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer REDACTED_MINICPM_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_3}\",
    \"stream\": true,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_3 STREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model3_stream\"}
    ]
  }"
{"error":{"message":"Authentication Error, Invalid proxy server token passed. Received API Key = sk-...pm-v, Key Hash (Token) = REDACTED_API_KEY_HASH. Unable to find token in cache or `LiteLLM_VerificationTokenTable`","type":"token_not_found_in_db","param":"key","code":"401"}}%       ➜  ~ curl -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_3}\",
    \"stream\": false,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_3 NONSTREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model3_nonstream\"}
    ]
  }"
{"id":"chatcmpl-b729a4a21e8836d9","created":1773707368,"model":"minicpm-v","object":"chat.completion","choices":[{"finish_reason":"stop","index":0,"message":{"content":"ROUTE_OK MODEL_3 NONSTREAM","role":"assistant"}}],"usage":{"completion_tokens":8,"prompt_tokens":36,"total_tokens":44}}%                                      ➜  ~ curl -N -sS "${API_BASE}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL_3}\",
    \"stream\": true,
    \"temperature\": 0,
    \"max_tokens\": 24,
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a routing test. Reply with exactly: ROUTE_OK MODEL_3 STREAM\"},
      {\"role\": \"user\", \"content\": \"trace=model3_stream\"}
    ]
  }"
data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"ROUTE","role":"assistant"}}]}

data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"_OK"}}]}

data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":" MODEL"}}]}

data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"_"}}]}

data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":"3"}}]}

data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"index":0,"delta":{"content":" STREAM"}}]}

data: {"id":"chatcmpl-8b1509692dfafbf6","created":1773707393,"model":"minicpm-v","object":"chat.completion.chunk","choices":[{"finish_reason":"stop","index":0,"delta":{}}]}

data: [DONE]

➜  ~
