
➜  ~ curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json"
{"data":[{"id":"qwen3.5-35b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-9b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-2b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"jan-code-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"nanbeige4-3b-thinking","object":"model","created":1677610602,"owned_by":"openai"},{"id":"minicpm-v","object":"model","created":1677610602,"owned_by":"openai"},{"id":"phi-4-instruct","object":"model","created":1677610602,"owned_by":"openai"}],"object":"list"}%                                                     ➜  ~ curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" | jq
{
  "data": [
    {
      "id": "qwen3.5-35b",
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
      "id": "phi-4-instruct",
      "object": "model",
      "created": 1677610602,
      "owned_by": "openai"
    }
  ],
  "object": "list"
}
➜  ~ curl -sS "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -w "\n\nHTTP %{http_code} | total %{time_total}s\n"
{"data":[{"id":"qwen3.5-35b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-9b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-2b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"jan-code-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"nanbeige4-3b-thinking","object":"model","created":1677610602,"owned_by":"openai"},{"id":"minicpm-v","object":"model","created":1677610602,"owned_by":"openai"},{"id":"phi-4-instruct","object":"model","created":1677610602,"owned_by":"openai"}],"object":"list"}

HTTP 200 | total 0.293117s
➜  ~ curl -v "$AETHER_BASE/models" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json"
*   Trying 51.81.153.226:443...
* Connected to api.aetherpro.tech (51.81.153.226) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
*  CAfile: /etc/ssl/certs/ca-certificates.crt
*  CApath: /etc/ssl/certs
* TLSv1.0 (OUT), TLS header, Certificate Status (22):
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.2 (IN), TLS header, Certificate Status (22):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.2 (IN), TLS header, Finished (20):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.3 (IN), TLS handshake, CERT verify (15):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.3 (IN), TLS handshake, Finished (20):
* TLSv1.2 (OUT), TLS header, Finished (20):
* TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (OUT), TLS header, Supplemental data (23):
* TLSv1.3 (OUT), TLS handshake, Finished (20):
* SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384
* ALPN, server accepted to use h2
* Server certificate:
*  subject: CN=api.aetherpro.tech
*  start date: Jan 19 16:57:02 2026 GMT
*  expire date: Apr 19 16:57:01 2026 GMT
*  subjectAltName: host "api.aetherpro.tech" matched cert's "api.aetherpro.tech"
*  issuer: C=US; O=Let's Encrypt; CN=R12
*  SSL certificate verify ok.
* Using HTTP2, server supports multiplexing
* Connection state changed (HTTP/2 confirmed)
* Copying HTTP/2 data in stream buffer to connection buffer after upgrade: len=0
* TLSv1.2 (OUT), TLS header, Supplemental data (23):
* TLSv1.2 (OUT), TLS header, Supplemental data (23):
* TLSv1.2 (OUT), TLS header, Supplemental data (23):
* Using Stream ID: 1 (easy handle 0x58b53c6859f0)
* TLSv1.2 (OUT), TLS header, Supplemental data (23):
> GET /v1/models HTTP/2
> Host: api.aetherpro.tech
> user-agent: curl/7.81.0
> accept: */*
> authorization: Bearer sk-aether-sovereign-master-key-2026
> content-type: application/json
> 
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
* old SSL session ID is stale, removing
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* Connection state changed (MAX_CONCURRENT_STREAMS == 128)!
* TLSv1.2 (OUT), TLS header, Supplemental data (23):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* TLSv1.2 (IN), TLS header, Supplemental data (23):
< HTTP/2 200 
< server: nginx/1.18.0 (Ubuntu)
< date: Fri, 13 Mar 2026 05:17:17 GMT
< content-type: application/json
< content-length: 666
< access-control-allow-methods: GET, POST, PUT, DELETE, OPTIONS, PATCH
< access-control-allow-headers: Authorization, Content-Type, X-Requested-With, Accept, Origin
< access-control-allow-credentials: true
< access-control-expose-headers: Content-Length, Content-Range, X-LiteLLM-Usage
< 
* TLSv1.2 (IN), TLS header, Supplemental data (23):
* Connection #0 to host api.aetherpro.tech left intact
{"data":[{"id":"qwen3.5-35b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-9b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"qwen3.5-2b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"jan-code-4b","object":"model","created":1677610602,"owned_by":"openai"},{"id":"nanbeige4-3b-thinking","object":"model","created":1677610602,"owned_by":"openai"},{"id":"minicpm-v","object":"model","created":1677610602,"owned_by":"openai"},{"id":"phi-4-instruct","object":"model","created":1677610602,"owned_by":"openai"}],"object":"list"}%                                                             ➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-2b",    
    "messages": [
      {"role": "system", "content": "You are a concise assistant. Created by AetherPro Technologies."},
      {"role": "user", "content": "Give me a one-sentence summary of what this model is good at."}
    ],
    "temperature": 0.7
  }' | jq
{
  "id": "chatcmpl-bd90e1d7615f7c36",
  "created": 1773379104,
  "model": "qwen3.5-2b",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "AetherPro Technologies has created a concise assistant designed to provide efficient, focused, and direct assistance.",
        "provider_specific_fields": {
          "reasoning": "AetherPro Technologies has created a concise assistant designed to provide efficient, focused, and direct assistance.",
          "reasoning_content": "AetherPro Technologies has created a concise assistant designed to provide efficient, focused, and direct assistance."
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 21,
    "prompt_tokens": 45,
    "total_tokens": 66
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minicpm-v", 
    "messages": [
      {"role": "system", "content": "You are a concise assistant. Created by AetherPro Technologies."},
      {"role": "user", "content": "Give me a one-sentence summary of what this model is good at."}
    ],
    "temperature": 0.7
  }' | jq
{
  "id": "chatcmpl-8a654a79a622cfd8",
  "created": 1773379135,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "This model efficiently generates concise and accurate one-sentence summaries.",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 13,
    "prompt_tokens": 41,
    "total_tokens": 54
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-2b",     
    "messages": [
      {"role": "user", "content": "Hello. Respond in one sentence."}
    ]
  }' | jq
{
  "id": "chatcmpl-ad3604769a26377c",
  "created": 1773379174,
  "model": "qwen3.5-2b",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "Hello! How can I assist you today?",
        "provider_specific_fields": {
          "reasoning": "Hello! How can I assist you today?",
          "reasoning_content": "Hello! How can I assist you today?"
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 10,
    "prompt_tokens": 19,
    "total_tokens": 29
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minicpm-v", 
    "messages": [
      {"role": "user", "content": "Hello. Respond in one sentence."}
    ]
  }' | jq
{
  "id": "chatcmpl-af9597c87fd618e7",
  "created": 1773379205,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "Hello",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 2,
    "prompt_tokens": 15,
    "total_tokens": 17
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-2b",
    "messages": [
      {"role": "user", "content": "Write one short paragraph explaining your strengths."}
    ],
    "temperature": 0.3
  }' | jq
{
  "id": "chatcmpl-a2d69ea3a8fcafc9",
  "created": 1773379241,
  "model": "qwen3.5-2b",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "My strengths lie in my ability to synthesize complex information into clear, actionable insights, ensuring that I can adapt quickly to new challenges and deliver high-quality results with precision and reliability.",
        "provider_specific_fields": {
          "reasoning": "My strengths lie in my ability to synthesize complex information into clear, actionable insights, ensuring that I can adapt quickly to new challenges and deliver high-quality results with precision and reliability.",
          "reasoning_content": "My strengths lie in my ability to synthesize complex information into clear, actionable insights, ensuring that I can adapt quickly to new challenges and deliver high-quality results with precision and reliability."
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 37,
    "prompt_tokens": 20,
    "total_tokens": 57
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minicpm-v", 
    "messages": [
      {"role": "user", "content": "Write one short paragraph explaining your strengths."}
    ],
    "temperature": 0.3
  }' | jq
{
  "id": "chatcmpl-80596a7b8437a4e3",
  "created": 1773379258,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "My strengths include strong analytical skills, excellent communication abilities, and a passion for continuous learning. I thrive in environments that require critical thinking and problem-solving, and I am adept at articulating complex ideas clearly and concisely. My curiosity and commitment to staying updated with the latest trends and technologies drive me to excel in my work and contribute positively to any team or project I am part of.",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 79,
    "prompt_tokens": 16,
    "total_tokens": 95
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-2b",     
    "messages": [
      {"role": "system", "content": "You are a senior software architect."},
      {"role": "user", "content": "I have an OpenAI-compatible gateway."},
      {"role": "assistant", "content": "Understood. What would you like to test?"},
      {"role": "user", "content": "Explain how to validate that chat completions are working end-to-end."}
    ],
    "temperature": 0.2
  }' | jq
{
  "id": "chatcmpl-9d77ef8fe67e2cb4",
  "created": 1773379302,
  "model": "qwen3.5-2b",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "To validate that chat completions are working end-to-end with an OpenAI-compatible gateway, you need to verify the entire communication pipeline: **Client → Gateway → API Server → Response**.\n\nSince you already have the gateway, the primary focus shifts to ensuring the **API Server** is correctly handling the request and returning the expected response format.\n\nHere is a structured approach to validation:\n\n### 1. Define the Test Scenario\nBefore writing code, define what \"success\" looks like.\n*   **Input**: A specific user message (e.g., \"Hello, how are you?\").\n*   **Expected Output**: A JSON object containing `message`, `role`, `content`, `model`, `usage`, and `created_at`.\n*   **Error Case**: A message that should trigger an error response (e.g., \"Invalid input\").\n\n### 2. The Validation Strategy (The \"Three-Step\" Approach)\n\nTo ensure end-to-end reliability, you should validate at three distinct layers:\n\n#### A. Connectivity & Authentication\n*   **Goal**: Verify the connection is alive and the identity is correct.\n*   **Action**: Send a request to the gateway.\n*   **Check**:\n    *   Does the gateway return a `200 OK` status?\n    *   Is the response body valid JSON?\n    *   Does the response contain the expected `Authorization` header or API key?\n\n#### B. Content & Format Validation\n*   **Goal**: Verify the data structure matches the OpenAI specification.\n*   **Action**: Send a request with a known payload.\n*   **Check**:\n    *   Is the `model` field present and matches the expected model?\n    *   Is the `usage` object (tokens, prompt_tokens, total_tokens) present?\n    *   Is the `created_at` timestamp valid?\n    *   **Crucial**: Does the `message` object contain the expected `role` (usually \"user\") and `content`?\n\n#### C. Error Handling & Latency\n*   **Goal**: Verify the system handles failures gracefully and responds within acceptable time.\n*   **Action**: Send a request that should fail (e.g., a null token count or invalid prompt).\n*   **Check**:\n    *   Does the gateway return a specific error code (e.g., `400` or `401`)?\n    *   Is the error message human-readable and relevant?\n    *   **Latency**: Does the response time exceed your threshold (e.g., > 5 seconds)?\n\n### 3. Implementation Example (Python/HTTP)\n\nSince you have a gateway, you can use a simple HTTP client to perform these tests. Here is a conceptual implementation using `requests` (Python) to validate a chat completion:\n\n```python\nimport requests\nimport json\n\ndef test_chat_completion():\n    # Configuration\n    base_url = \"https://api.openai.com/v1\"\n    api_key = \"YOUR_API_KEY\"\n    test_message = \"Hello, this is a test message.\"\n    \n    # 1. Send Request\n    response = requests.get(f\"{base_url}/chat/completions\", \n                           headers={\"Authorization\": f\"Bearer {api_key}\"},\n                           json={\"model\": \"gpt-3.5-turbo\", \"messages\": [{\"role\": \"user\", \"content\": test_message}]})\n    \n    # 2. Validate Status Code\n    if response.status_code != 200:\n        print(f\"❌ FAILED: Status Code {response.status_code}\")\n        return False\n    \n    # 3. Validate Response Structure\n    try:\n        data = response.json()\n        \n        # Check required fields\n        if \"message\" not in data:\n            print(\"❌ FAILED: Missing 'message' field\")\n            return False\n            \n        if \"content\" not in data[\"message\"]:\n            print(\"❌ FAILED: Missing 'content' field\")\n            return False\n            \n        if \"model\" not in data[\"message\"]:\n            print(\"❌ FAILED: Missing 'model' field\")\n            return False\n            \n        # Check usage metrics\n        if \"usage\" not in data:\n            print(\"❌ FAILED: Missing 'usage' field\")\n            return False\n            \n        # Check response time\n        elapsed = response.elapsed.total_seconds()\n        if elapsed > 5: # Adjust threshold as needed\n            print(f\"⚠️  WARNING: Latency {elapsed:.2f}s is too high\")\n            \n        print(\"✅ PASSED: Chat completion validated successfully\")\n        return True\n        \n    except json.JSONDecodeError:\n        print(\"❌ FAILED: Response is not valid JSON\")\n        return False\n\nif __name__ == \"__main__\":\n    test_chat_completion()\n```\n\n### 4. Critical Considerations for OpenAI Gateways\n\n*   **Rate Limiting**: Ensure your gateway has a high enough rate limit (e.g., 100+ requests per second) to avoid triggering a `429 Too Many Requests` error during validation.\n*   **Model Specificity**: If you are testing multiple models, ensure the gateway supports the specific model version you are testing.\n*   **Token Counting**: OpenAI calculates tokens based on the actual content of the message. Ensure your test payload is large enough to trigger token counting logic (e.g., 100+ tokens) to verify the `usage` object is populated correctly.\n\n### Summary Checklist for Your Gateway\n1.  [ ] **Connectivity**: Can I reach the server?\n2.  [ ] **Auth**: Is the token valid?\n3.  [ ] **Format**: Is the JSON structure correct?\n4.  [ ] **Content**: Is the message content readable?\n5.  [ ] **Time**: Is the response fast enough?\n\nWould you like to see how to implement this using a specific framework (like Node.js, Go, or Python) or do you need help setting up a test environment?",
        "provider_specific_fields": {
          "reasoning": "To validate that chat completions are working end-to-end with an OpenAI-compatible gateway, you need to verify the entire communication pipeline: **Client → Gateway → API Server → Response**.\n\nSince you already have the gateway, the primary focus shifts to ensuring the **API Server** is correctly handling the request and returning the expected response format.\n\nHere is a structured approach to validation:\n\n### 1. Define the Test Scenario\nBefore writing code, define what \"success\" looks like.\n*   **Input**: A specific user message (e.g., \"Hello, how are you?\").\n*   **Expected Output**: A JSON object containing `message`, `role`, `content`, `model`, `usage`, and `created_at`.\n*   **Error Case**: A message that should trigger an error response (e.g., \"Invalid input\").\n\n### 2. The Validation Strategy (The \"Three-Step\" Approach)\n\nTo ensure end-to-end reliability, you should validate at three distinct layers:\n\n#### A. Connectivity & Authentication\n*   **Goal**: Verify the connection is alive and the identity is correct.\n*   **Action**: Send a request to the gateway.\n*   **Check**:\n    *   Does the gateway return a `200 OK` status?\n    *   Is the response body valid JSON?\n    *   Does the response contain the expected `Authorization` header or API key?\n\n#### B. Content & Format Validation\n*   **Goal**: Verify the data structure matches the OpenAI specification.\n*   **Action**: Send a request with a known payload.\n*   **Check**:\n    *   Is the `model` field present and matches the expected model?\n    *   Is the `usage` object (tokens, prompt_tokens, total_tokens) present?\n    *   Is the `created_at` timestamp valid?\n    *   **Crucial**: Does the `message` object contain the expected `role` (usually \"user\") and `content`?\n\n#### C. Error Handling & Latency\n*   **Goal**: Verify the system handles failures gracefully and responds within acceptable time.\n*   **Action**: Send a request that should fail (e.g., a null token count or invalid prompt).\n*   **Check**:\n    *   Does the gateway return a specific error code (e.g., `400` or `401`)?\n    *   Is the error message human-readable and relevant?\n    *   **Latency**: Does the response time exceed your threshold (e.g., > 5 seconds)?\n\n### 3. Implementation Example (Python/HTTP)\n\nSince you have a gateway, you can use a simple HTTP client to perform these tests. Here is a conceptual implementation using `requests` (Python) to validate a chat completion:\n\n```python\nimport requests\nimport json\n\ndef test_chat_completion():\n    # Configuration\n    base_url = \"https://api.openai.com/v1\"\n    api_key = \"YOUR_API_KEY\"\n    test_message = \"Hello, this is a test message.\"\n    \n    # 1. Send Request\n    response = requests.get(f\"{base_url}/chat/completions\", \n                           headers={\"Authorization\": f\"Bearer {api_key}\"},\n                           json={\"model\": \"gpt-3.5-turbo\", \"messages\": [{\"role\": \"user\", \"content\": test_message}]})\n    \n    # 2. Validate Status Code\n    if response.status_code != 200:\n        print(f\"❌ FAILED: Status Code {response.status_code}\")\n        return False\n    \n    # 3. Validate Response Structure\n    try:\n        data = response.json()\n        \n        # Check required fields\n        if \"message\" not in data:\n            print(\"❌ FAILED: Missing 'message' field\")\n            return False\n            \n        if \"content\" not in data[\"message\"]:\n            print(\"❌ FAILED: Missing 'content' field\")\n            return False\n            \n        if \"model\" not in data[\"message\"]:\n            print(\"❌ FAILED: Missing 'model' field\")\n            return False\n            \n        # Check usage metrics\n        if \"usage\" not in data:\n            print(\"❌ FAILED: Missing 'usage' field\")\n            return False\n            \n        # Check response time\n        elapsed = response.elapsed.total_seconds()\n        if elapsed > 5: # Adjust threshold as needed\n            print(f\"⚠️  WARNING: Latency {elapsed:.2f}s is too high\")\n            \n        print(\"✅ PASSED: Chat completion validated successfully\")\n        return True\n        \n    except json.JSONDecodeError:\n        print(\"❌ FAILED: Response is not valid JSON\")\n        return False\n\nif __name__ == \"__main__\":\n    test_chat_completion()\n```\n\n### 4. Critical Considerations for OpenAI Gateways\n\n*   **Rate Limiting**: Ensure your gateway has a high enough rate limit (e.g., 100+ requests per second) to avoid triggering a `429 Too Many Requests` error during validation.\n*   **Model Specificity**: If you are testing multiple models, ensure the gateway supports the specific model version you are testing.\n*   **Token Counting**: OpenAI calculates tokens based on the actual content of the message. Ensure your test payload is large enough to trigger token counting logic (e.g., 100+ tokens) to verify the `usage` object is populated correctly.\n\n### Summary Checklist for Your Gateway\n1.  [ ] **Connectivity**: Can I reach the server?\n2.  [ ] **Auth**: Is the token valid?\n3.  [ ] **Format**: Is the JSON structure correct?\n4.  [ ] **Content**: Is the message content readable?\n5.  [ ] **Time**: Is the response fast enough?\n\nWould you like to see how to implement this using a specific framework (like Node.js, Go, or Python) or do you need help setting up a test environment?",
          "reasoning_content": "To validate that chat completions are working end-to-end with an OpenAI-compatible gateway, you need to verify the entire communication pipeline: **Client → Gateway → API Server → Response**.\n\nSince you already have the gateway, the primary focus shifts to ensuring the **API Server** is correctly handling the request and returning the expected response format.\n\nHere is a structured approach to validation:\n\n### 1. Define the Test Scenario\nBefore writing code, define what \"success\" looks like.\n*   **Input**: A specific user message (e.g., \"Hello, how are you?\").\n*   **Expected Output**: A JSON object containing `message`, `role`, `content`, `model`, `usage`, and `created_at`.\n*   **Error Case**: A message that should trigger an error response (e.g., \"Invalid input\").\n\n### 2. The Validation Strategy (The \"Three-Step\" Approach)\n\nTo ensure end-to-end reliability, you should validate at three distinct layers:\n\n#### A. Connectivity & Authentication\n*   **Goal**: Verify the connection is alive and the identity is correct.\n*   **Action**: Send a request to the gateway.\n*   **Check**:\n    *   Does the gateway return a `200 OK` status?\n    *   Is the response body valid JSON?\n    *   Does the response contain the expected `Authorization` header or API key?\n\n#### B. Content & Format Validation\n*   **Goal**: Verify the data structure matches the OpenAI specification.\n*   **Action**: Send a request with a known payload.\n*   **Check**:\n    *   Is the `model` field present and matches the expected model?\n    *   Is the `usage` object (tokens, prompt_tokens, total_tokens) present?\n    *   Is the `created_at` timestamp valid?\n    *   **Crucial**: Does the `message` object contain the expected `role` (usually \"user\") and `content`?\n\n#### C. Error Handling & Latency\n*   **Goal**: Verify the system handles failures gracefully and responds within acceptable time.\n*   **Action**: Send a request that should fail (e.g., a null token count or invalid prompt).\n*   **Check**:\n    *   Does the gateway return a specific error code (e.g., `400` or `401`)?\n    *   Is the error message human-readable and relevant?\n    *   **Latency**: Does the response time exceed your threshold (e.g., > 5 seconds)?\n\n### 3. Implementation Example (Python/HTTP)\n\nSince you have a gateway, you can use a simple HTTP client to perform these tests. Here is a conceptual implementation using `requests` (Python) to validate a chat completion:\n\n```python\nimport requests\nimport json\n\ndef test_chat_completion():\n    # Configuration\n    base_url = \"https://api.openai.com/v1\"\n    api_key = \"YOUR_API_KEY\"\n    test_message = \"Hello, this is a test message.\"\n    \n    # 1. Send Request\n    response = requests.get(f\"{base_url}/chat/completions\", \n                           headers={\"Authorization\": f\"Bearer {api_key}\"},\n                           json={\"model\": \"gpt-3.5-turbo\", \"messages\": [{\"role\": \"user\", \"content\": test_message}]})\n    \n    # 2. Validate Status Code\n    if response.status_code != 200:\n        print(f\"❌ FAILED: Status Code {response.status_code}\")\n        return False\n    \n    # 3. Validate Response Structure\n    try:\n        data = response.json()\n        \n        # Check required fields\n        if \"message\" not in data:\n            print(\"❌ FAILED: Missing 'message' field\")\n            return False\n            \n        if \"content\" not in data[\"message\"]:\n            print(\"❌ FAILED: Missing 'content' field\")\n            return False\n            \n        if \"model\" not in data[\"message\"]:\n            print(\"❌ FAILED: Missing 'model' field\")\n            return False\n            \n        # Check usage metrics\n        if \"usage\" not in data:\n            print(\"❌ FAILED: Missing 'usage' field\")\n            return False\n            \n        # Check response time\n        elapsed = response.elapsed.total_seconds()\n        if elapsed > 5: # Adjust threshold as needed\n            print(f\"⚠️  WARNING: Latency {elapsed:.2f}s is too high\")\n            \n        print(\"✅ PASSED: Chat completion validated successfully\")\n        return True\n        \n    except json.JSONDecodeError:\n        print(\"❌ FAILED: Response is not valid JSON\")\n        return False\n\nif __name__ == \"__main__\":\n    test_chat_completion()\n```\n\n### 4. Critical Considerations for OpenAI Gateways\n\n*   **Rate Limiting**: Ensure your gateway has a high enough rate limit (e.g., 100+ requests per second) to avoid triggering a `429 Too Many Requests` error during validation.\n*   **Model Specificity**: If you are testing multiple models, ensure the gateway supports the specific model version you are testing.\n*   **Token Counting**: OpenAI calculates tokens based on the actual content of the message. Ensure your test payload is large enough to trigger token counting logic (e.g., 100+ tokens) to verify the `usage` object is populated correctly.\n\n### Summary Checklist for Your Gateway\n1.  [ ] **Connectivity**: Can I reach the server?\n2.  [ ] **Auth**: Is the token valid?\n3.  [ ] **Format**: Is the JSON structure correct?\n4.  [ ] **Content**: Is the message content readable?\n5.  [ ] **Time**: Is the response fast enough?\n\nWould you like to see how to implement this using a specific framework (like Node.js, Go, or Python) or do you need help setting up a test environment?"
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 1288,
    "prompt_tokens": 67,
    "total_tokens": 1355
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minicpm-v", 
    "messages": [
      {"role": "system", "content": "You are a senior software architect."},
      {"role": "user", "content": "I have an OpenAI-compatible gateway."},
      {"role": "assistant", "content": "Understood. What would you like to test?"},
      {"role": "user", "content": "Explain how to validate that chat completions are working end-to-end."}
    ],
    "temperature": 0.2
  }' | jq
{
  "id": "chatcmpl-bd2895f9332bee99",
  "created": 1773379348,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "To validate that chat completions are working end-to-end, you can follow these steps:\n\n1. **Define Test Cases**: Identify the scenarios you want to test. These should cover a range of typical and edge cases that users might encounter.\n\n2. **Set Up Test Environment**: Ensure you have a test environment that mirrors the production environment as closely as possible. This includes the same network conditions, server configurations, and any other relevant factors.\n\n3. **Use a Test Framework**: Utilize a testing framework that supports API testing. Tools like Postman, Insomnia, or custom scripts using languages like Python (with libraries like requests or Playwright) can be effective.\n\n4. **Send Test Requests**: Send requests to your OpenAI-compatible gateway with the defined test cases. Ensure you include all necessary parameters, such as the model, prompt, and any additional settings.\n\n5. **Capture Responses**: Record the responses from the gateway. Pay attention to the format and content of the responses to ensure they match expectations.\n\n6. **Compare Expected vs. Actual Results**: For each test case, compare the actual response from the gateway with the expected response. This can be done manually or by writing automated scripts to handle the comparison.\n\n7. **Check for Consistency**: Ensure that the responses are consistent across multiple requests for the same input. This helps in identifying any issues related to statefulness or randomness in the responses.\n\n8. **Test for Edge Cases**: Specifically test scenarios that are likely to cause issues, such as very long prompts, very short prompts, special characters, and edge cases related to the model's capabilities.\n\n9. **Monitor for Errors**: Keep an eye out for any errors or exceptions that are raised during testing. Document these and investigate them to understand the root cause.\n\n10. **Iterate and Refine**: Based on the test results, refine your test cases and repeat the process. This iterative approach helps in thoroughly validating the system.\n\n11. **Document the Validation Process**: Keep a detailed record of the validation process, including test cases, expected results, actual results, and any issues encountered. This documentation can be invaluable for future reference and for onboarding new team members.\n\nBy following these steps, you can systematically validate that your chat completions are working as expected end-to-end.",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 464,
    "prompt_tokens": 63,
    "total_tokens": 527
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-2b",     
    "messages": [
      {"role": "user", "content": "Return a JSON object with keys status, summary, and confidence."}
    ],
    "response_format": {
      "type": "json_object"
    },
    "temperature": 0
  }' | jq
{
  "id": "chatcmpl-9948428f190963a7",
  "created": 1773379385,
  "model": "qwen3.5-2b",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "{\n  \"status\": \"success\",\n  \"summary\": \"JSON object with keys status, summary, and confidence generated successfully.\",\n  \"confidence\": 0.95\n}",
        "provider_specific_fields": {
          "reasoning": "{\n  \"status\": \"success\",\n  \"summary\": \"JSON object with keys status, summary, and confidence generated successfully.\",\n  \"confidence\": 0.95\n}",
          "reasoning_content": "{\n  \"status\": \"success\",\n  \"summary\": \"JSON object with keys status, summary, and confidence generated successfully.\",\n  \"confidence\": 0.95\n}"
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 41,
    "prompt_tokens": 25,
    "total_tokens": 66
  }
}
➜  ~ curl -sS "$AETHER_BASE/chat/completions" \
  -H "Authorization: Bearer $AETHER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minicpm-v", 
    "messages": [
      {"role": "user", "content": "Return a JSON object with keys status, summary, and confidence."}
    ],
    "response_format": {
      "type": "json_object"
    },
    "temperature": 0
  }' | jq
{
  "id": "chatcmpl-a66b0e8f69513475",
  "created": 1773379398,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "{\n  \"status\": \"success\",\n  \"summary\": \"The model is confident in its prediction.\",\n  \"confidence\": 0.95\n}",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 33,
    "prompt_tokens": 21,
    "total_tokens": 54
  }
}
➜  ~ 

