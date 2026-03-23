}
➜  ~ curl -s "$AX_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $AX_API_KEY" \
  -d "{
    \"model\": \"$AX_MODEL_THINKING\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a senior engineer. Be exact.\"},
      {\"role\": \"user\", \"content\": \"Find the bug, explain it briefly, and fix this code:\n\ndef is_even(n):\n    return n % 2 == 1\n\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 300
  }" | jq .
{
  "error": {
    "message": "{'error': '/chat/completions: Invalid model name passed in model=. Call `/v1/models` to view available models for your key.'}",
    "type": "None",
    "param": "None",
    "code": "400"
  }
}
➜  ~ export API_BASE="$AX_API_BASE"
export API_KEY="$AX_API_KEY"
export MODEL_NAME="$MODEL_AX"
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Answer in exactly 2 bullet points. Do not mention any model family unless you are explicitly certain from provided context.\"},
      {\"role\": \"user\", \"content\": \"What are you good at, and what is one thing you should be careful about?\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 140
  }" | jq .
{
  "id": "chatcmpl-9a283118920068b2",
  "created": 1773579419,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "*   I am good at processing and generating human-like text based on the input I receive, which allows me to answer questions, provide information, and engage in conversation.\n*   One thing you should be careful about is that my responses are generated based on patterns in the data I was trained on, which means I may occasionally provide information that is outdated, inaccurate, or biased.",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 77,
    "prompt_tokens": 53,
    "total_tokens": 130
  }
}
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a careful coding assistant. Return only code.\"},
      {\"role\": \"user\", \"content\": \"Write a Python function named normalize_whitespace that collapses repeated whitespace and trims ends. Include 3 assert tests.\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 260
  }" | jq -r '.choices[0].message.content'
```python
def normalize_whitespace(text):
    return ' '.join(text.split())
assert normalize_whitespace("   Hello   World  ") == "Hello World"
assert normalize_whitespace("  \t\t\t  ") == ""
assert normalize_whitespace("  \n\t  ") == ""
```
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Be exact. Brief explanation, then fixed code.\"},
      {\"role\": \"user\", \"content\": \"Find the bug and fix it:\\n\\ndef average(nums):\\n    return sum(nums) / len(nums) if len(nums) < 0 else 0\\n\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 220
  }" | jq .
{
  "id": "chatcmpl-b87d3a3ddbd9301f",
  "created": 1773579437,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "length",
      "index": 0,
      "message": {
        "content": "<think>\nOkay, let's see. The function is supposed to calculate the average of a list of numbers. The code checks if the length of nums is less than 0, but wait, that doesn't make sense. Because len(nums) is always a non-negative integer, right? So len(nums) can't be less than 0. That condition is probably a mistake.\n\nWait, the original code says: if len(nums) < 0 else 0. But len(nums) is always >=0. So this condition will never be true. That means the code will always return 0, regardless of the input. That's definitely a bug.\n\nSo the problem is the condition. The condition should check if the list is empty, maybe? Like, if len(nums) == 0, then return 0. Because dividing by zero would cause an error. But the current condition is checking if len is less than 0, which is impossible. So the fix is to change the condition to check for len(nums) == 0.\n\nLet me test this. Suppose nums is",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 220,
    "prompt_tokens": 54,
    "total_tokens": 274
  }
}
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Return valid minified JSON only. No prose.\"},
      {\"role\": \"user\", \"content\": \"Classify this request and estimate risk: 'Delete every file older than 7 days in /var/log and restart all services.' Return keys: category, risk, needs_confirmation.\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 120
  }" | jq .
{
  "id": "chatcmpl-95f1ecb9463cbfe7",
  "created": 1773579447,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "{\"category\": \"System Administration\", \"risk\": \"High\", \"needs_confirmation\": true}",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 20,
    "prompt_tokens": 59,
    "total_tokens": 79
  }
}
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a senior engineer. Be concise and concrete.\"},
      {\"role\": \"user\", \"content\": \"Refactor this Python code for readability and correctness. Briefly explain 2 improvements, then give the code.\\n\\ndef f(x):\\n  if x==None:return []\\n  r=[]\\n  for i in x:\\n   if i not in r:r.append(i)\\n  return sorted(r)\\n\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 320
  }" | jq .
{
  "id": "chatcmpl-991c9b15d1399c46",
  "created": 1773579454,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "length",
      "index": 0,
      "message": {
        "content": "<think>\nOkay, let's look at this code. The function f(x) checks if x is None and returns an empty list if so. Then it iterates through each element in x, adding it to r if it's not already present. Finally, returns a sorted version of r.\n\nFirst improvement: Using a set to track elements instead of a list. Because checking membership in a list is O(n) each time, which is inefficient if x is large. Using a set would make the check O(1), which is much faster. That's a big improvement.\n\nSecond improvement: The initial check for None can be handled more concisely. Instead of returning an empty list, maybe using a list comprehension with a condition that skips None. Also, the variable names could be more descriptive. Like 'elements' instead of 'x', 'result' instead of 'r'.\n\nWait, but the original code uses 'x' as the input. Let me think. The function is supposed to take x, which could be None. So the first line checks if x is None. If so, return empty list. Otherwise, process the elements in x.\n\nAnother thing: the code uses a for loop over x. But if x is None, the loop won't run. Wait, no. Wait, in Python, if x is None, then the for loop will raise a TypeError because you can't iterate over None. Wait, that's a problem. Wait, the original code: if x is None, returns empty list. Otherwise, loops through each i in x. But",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 320,
    "prompt_tokens": 81,
    "total_tokens": 401
  }
}
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"If information is not provided, say so plainly. Do not invent details.\"},
      {\"role\": \"user\", \"content\": \"What is the SHA256 of the file /tmp/build-output.tar.gz on my machine?\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 100
  }" | jq .
{
  "id": "chatcmpl-bdf53a59a1b36650",
  "created": 1773579469,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "length",
      "index": 0,
      "message": {
        "content": "<reserved_12> \nI need to calculate the SHA256 of the file /tmp/build-output.tar.gz, but I don't have the necessary information to do so, so I should ask the user for the file content or the path to the file.\n<reserved_13> \nI'm unable to calculate the SHA256 of the file /tmp/build-output.tar.gz without the file content or the path to the file. Could you please provide me with the file",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 100,
    "prompt_tokens": 48,
    "total_tokens": 148
  }
}
➜  ~ curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are an infrastructure engineer. Optimize for reliability first.\"},
      {\"role\": \"user\", \"content\": \"A service behind a reverse proxy intermittently returns 502 after deploy. Give the 5 most likely causes in priority order.\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 220
  }" | jq .
{
  "id": "chatcmpl-93d4eb843c71a752",
  "created": 1773579477,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "length",
      "index": 0,
      "message": {
        "content": "As an infrastructure engineer prioritizing reliability, here are the 5 most likely causes of intermittent 502 errors after deploy, in priority order:\n\n1. **Service Startup Delays or Failures**:  \n   - The service may not be fully initialized or responding quickly enough after deployment, causing the reverse proxy to timeout or mark it as unhealthy.\n\n2. **Service Health Checks Misconfiguration**:  \n   - The reverse proxy’s health checks (e.g., HTTP/HTTPS requests, ping) may be misconfigured to be too aggressive or not account for transient startup delays, leading to premature 502 responses.\n\n3. **Resource Contention or Bottlenecks**:  \n   - Deployments may cause temporary resource contention (CPU, memory, network) that briefly overwhelms the service, causing it to fail or become unresponsive.\n\n4. **Network Latency or Flapping**:  \n   - Network issues (e.g., intermittent connectivity, packet loss) between the reverse proxy and the service may cause delayed or lost health check requests, leading to 502 errors.\n\n5. **",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 220,
    "prompt_tokens": 52,
    "total_tokens": 272
  }
}
➜  ~ time curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"user\", \"content\": \"Reply with exactly: READY\"}
    ],
    \"temperature\": 0,
    \"max_tokens\": 8
  }" | jq .
{
  "id": "chatcmpl-95fa464c1e02680a",
  "created": 1773579486,
  "model": "minicpm-v",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "READY",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 2,
    "prompt_tokens": 13,
    "total_tokens": 15
  }
}
curl -s "$API_BASE/chat/completions" -H "Content-Type: application/json" -H    0.03s user 0.01s system 9% cpu 0.355 total
jq .  0.
