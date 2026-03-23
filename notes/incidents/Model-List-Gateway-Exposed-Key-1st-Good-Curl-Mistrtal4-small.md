➜  ~ curl -s https://api.aetherpro.tech/v1/models \
  -H "Authorization: Bearer REDACTED_GATEWAY_API_KEY" | jq .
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
      "id": "mistral4-small",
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
➜  ~ curl -s http://100.79.252.28:8000/v1/models | jq .
{
  "object": "list",
  "data": [
    {
      "id": "mistral4-small",
      "object": "model",
      "created": 1773904122,
      "owned_by": "vllm",
      "root": "/models/cyankiwi/Mistral-Small-4-119B-2603-AWQ-4bit",
      "parent": null,
      "max_model_len": 32768,
      "permission": [
        {
          "id": "modelperm-8d00107f184a22d5",
          "object": "model_permission",
          "created": 1773904122,
          "allow_create_engine": false,
          "allow_sampling": true,
          "allow_logprobs": true,
          "allow_search_indices": false,
          "allow_view": true,
          "allow_fine_tuning": false,
          "organization": "*",
          "group": null,
          "is_blocking": false
        }
      ]
    }
  ]
}
➜  ~ curl -s http://100.79.252.28:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "mistral4-small",
    "messages": [
      {"role": "user", "content": "Reply with exactly: direct mistral works"}
    ],
    "temperature": 0,
    "max_tokens": 16
  }' | jq .
{
  "id": "chatcmpl-ba1580742b6685d1",
  "object": "chat.completion",
  "created": 1773904135,
  "model": "mistral4-small",
  "choices": [
    {
      "index": 0,
      "message": {
        "role": "assistant",
        "content": "Direct Mistral works",
        "refusal": null,
        "annotations": null,
        "audio": null,
        "function_call": null,
        "tool_calls": [],
        "reasoning": null
      },
      "logprobs": null,
      "finish_reason": "stop",
      "stop_reason": null,
      "token_ids": null
    }
  ],
  "service_tier": null,
  "system_fingerprint": null,
  "usage": {
    "prompt_tokens": 23,
    "total_tokens": 28,
    "completion_tokens": 5,
    "prompt_tokens_details": null
  },
  "prompt_logprobs": null,
  "prompt_token_ids": null,
  "kv_transfer_params": null
}
➜  ~ curl -s https://api.aetherpro.tech/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer REDACTED_GATEWAY_API_KEY" \
  -d '{
    "model": "mistral4-small",
    "messages": [
      {"role": "user", "content": "Reply with exactly: gateway mistral works"}
    ],
    "temperature": 0,
    "max_tokens": 16,
    "stream": false
  }' | jq .
{
  "id": "chatcmpl-a9e7acc9018f9730",
  "created": 1773904298,
  "model": "hosted_vllm/mistral4-small",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "gateway mistral works",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 6,
    "prompt_tokens": 23,
    "total_tokens": 29
  }
}
➜  ~ curl -s https://api.aetherpro.tech/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer REDACTED_GATEWAY_API_KEY" \
  -d '{
    "model": "mistral4-small",
    "messages": [
      {"role": "user", "content": "In one sentence, describe why self-hosted inference matters."}
    ],
    "temperature": 0.2,
    "max_tokens": 64,
    "stream": false
  }' | jq .
{
  "id": "chatcmpl-bf596d32181125af",
  "created": 1773904341,
  "model": "hosted_vllm/mistral4-small",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "Self-hosted inference matters because it gives you full control over your data, models, and costs while ensuring privacy, customization, and independence from third-party services.",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 34,
    "prompt_tokens": 27,
    "total_tokens": 61
  }
}
➜  ~
