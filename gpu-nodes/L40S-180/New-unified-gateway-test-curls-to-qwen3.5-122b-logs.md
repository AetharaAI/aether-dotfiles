➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Return exactly the word READY.\"},
      {\"role\": \"user\", \"content\": \"READY\"}
    ],
    \"temperature\": 0,
    \"max_tokens\": 8
  }" | jq .
{
  "id": "chatcmpl-872213c9e00ddc6b",
  "created": 1773663808,
  "model": "hosted_vllm/qwen3.5-122",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "length",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "Thinking Process:\n\n1.  **",
        "provider_specific_fields": {
          "reasoning": "Thinking Process:\n\n1.  **",
          "reasoning_content": "Thinking Process:\n\n1.  **"
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 8,
    "prompt_tokens": 22,
    "total_tokens": 30
  }
}
➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Return exactly READY.\"},
      {\"role\": \"user\", \"content\": \"READY\"}
    ],
    \"temperature\": 0,
    \"max_tokens\": 16,
    \"extra_body\": {
      \"chat_template_kwargs\": {
        \"enable_thinking\": false
      }
    }
  }" | jq .
{
  "id": "chatcmpl-a4753573c606555f",
  "created": 1773664114,
  "model": "hosted_vllm/qwen3.5-122",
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
    "prompt_tokens": 22,
    "total_tokens": 24
  }
}
➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a precise infrastructure assistant. Answer in 3 bullets.\"}, 
      {\"role\": \"user\", \"content\": \"Why does routing small tasks to smaller models reduce cost and latency?\"}
    ],
    \"temperature\": 0.2,
    \"max_tokens\": 180,
    \"extra_body\": {
      \"chat_template_kwargs\": {
        \"enable_thinking\": false
      }
    }
  }" | jq -r '.choices[0].message.content'
*   **Lower Computational Overhead**: Smaller models require significantly fewer floating-point operations (FLOPs) and less GPU memory, directly reducing the compute resources needed per token and lowering cloud infrastructure costs.
*   **Reduced Inference Time**: With fewer parameters to process, smaller models generate responses faster, decreasing the time-to-first-token and overall latency for simple queries that do not require complex reasoning.
*   **Optimized Resource Allocation**: Routing trivial tasks away from large, expensive models prevents them from becoming bottlenecks, allowing high-capacity models to focus exclusively on complex tasks that truly justify their higher operational costs.
➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Return only code. No markdown.\"},
      {\"role\": \"user\", \"content\": \"Write a Python function is_even(n) and one assert test.\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 120,
    \"extra_body\": {
      \"chat_template_kwargs\": {
        \"enable_thinking\": false
      }
    }
  }" | jq -r '.choices[0].message.content'
def is_even(n):
    return n % 2 == 0

assert is_even(4) == True
➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Return valid minified JSON only. No prose.\"},
      {\"role\": \"user\", \"content\": \"Classify this task: build a telephony voice agent. Return keys task, domain, complexity.\"}
    ],
    \"temperature\": 0,
    \"max_tokens\": 80,
    \"extra_body\": {
      \"chat_template_kwargs\": {
        \"enable_thinking\": false
      }
    }
  }" | jq .
{
  "id": "chatcmpl-9fad0db452df3e9c",
  "created": 1773664228,
  "model": "hosted_vllm/qwen3.5-122",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "stop",
      "index": 0,
      "message": {
        "content": "{\"task\":\"build a telephony voice agent\",\"domain\":\"telecommunications\",\"complexity\":\"high\"}",
        "role": "assistant"
      }
    }
  ],
  "usage": {
    "completion_tokens": 21,
    "prompt_tokens": 47,
    "total_tokens": 68
  }
}
➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a careful reasoning assistant.\"},
      {\"role\": \"user\", \"content\": \"Explain step by step how to choose between a 2B, 4B, 9B, and 122B model for routing tasks in a multi-model gateway.\"}
    ],
    \"temperature\": 0.2,
    \"max_tokens\": 600
  }" | jq .
{
  "id": "chatcmpl-8e1020046d39064c",
  "created": 1773664256,
  "model": "hosted_vllm/qwen3.5-122",
  "object": "chat.completion",
  "choices": [
    {
      "finish_reason": "length",
      "index": 0,
      "message": {
        "content": null,
        "role": "assistant",
        "reasoning_content": "Here's a thinking process that leads to the suggested guide for choosing between different model sizes in a multi-model gateway:\n\n1.  **Deconstruct the Request:**\n    *   **Task:** Explain step-by-step how to choose between specific model sizes (2B, 4B, 9B, 122B).\n    *   **Context:** Routing tasks in a multi-model gateway (a system that directs incoming requests to the most appropriate model).\n    *   **Goal:** Provide a logical, actionable framework for decision-making.\n    *   **Implicit Need:** The user wants to understand the trade-offs (cost, latency, quality, capability) associated with each model size in the context of *routing*.\n\n2.  **Analyze the Model Sizes:**\n    *   *2B (2 Billion Parameters):* Very small, fast, cheap, low capability. Good for simple tasks, classification, extraction.\n    *   *4B (4 Billion Parameters):* Small, fast, cheap, moderate capability. Good for summarization, simple Q&A.\n    *   *9B (9 Billion Parameters):* Medium, balanced. Good for reasoning, coding, complex instructions.\n    *   *122B (122 Billion Parameters):* Large, slow, expensive, high capability. Good for complex reasoning, creative writing, nuanced understanding, few-shot learning.\n    *   *Note:* The specific numbers (2, 4, 9, 122) look like they might refer to specific open-source families (e.g., Llama, Mistral, Qwen), but the exact numbers aren't as important as the *tiers* they represent (Small, Medium, Large, Massive). I should treat them as representative tiers.\n\n3.  **Identify Key Decision Factors:**\n    To choose the right model for a specific task, I need to evaluate based on:\n    *   Task Complexity (What needs to be done?)\n    *   Latency Requirements (How fast does it need to be?)\n    *   Cost Constraints (What's the budget?)\n    *   Accuracy/Quality Needs (How wrong can it be?)\n    *   Context Window (How much data needs processing?)\n    *   Hardware/Infrastructure (What can we run?)\n\n4.  **Develop a Step-by-Step Framework:**\n    *   *Step 1: Task Classification.* Categorize the incoming request.\n    *   *Step 2: Define Constraints.* Set hard limits on latency and cost.\n    *   *Step 3: Capability Mapping.* Match task complexity to model size.\n    *   *Step 4: Cost-Benefit Analysis.* Calculate ROI.\n    *   *Step 5: Testing & Validation.* Empirical evidence.\n    *   *Step 6: Dynamic Routing Logic.* How",
        "provider_specific_fields": {
          "reasoning": "Here's a thinking process that leads to the suggested guide for choosing between different model sizes in a multi-model gateway:\n\n1.  **Deconstruct the Request:**\n    *   **Task:** Explain step-by-step how to choose between specific model sizes (2B, 4B, 9B, 122B).\n    *   **Context:** Routing tasks in a multi-model gateway (a system that directs incoming requests to the most appropriate model).\n    *   **Goal:** Provide a logical, actionable framework for decision-making.\n    *   **Implicit Need:** The user wants to understand the trade-offs (cost, latency, quality, capability) associated with each model size in the context of *routing*.\n\n2.  **Analyze the Model Sizes:**\n    *   *2B (2 Billion Parameters):* Very small, fast, cheap, low capability. Good for simple tasks, classification, extraction.\n    *   *4B (4 Billion Parameters):* Small, fast, cheap, moderate capability. Good for summarization, simple Q&A.\n    *   *9B (9 Billion Parameters):* Medium, balanced. Good for reasoning, coding, complex instructions.\n    *   *122B (122 Billion Parameters):* Large, slow, expensive, high capability. Good for complex reasoning, creative writing, nuanced understanding, few-shot learning.\n    *   *Note:* The specific numbers (2, 4, 9, 122) look like they might refer to specific open-source families (e.g., Llama, Mistral, Qwen), but the exact numbers aren't as important as the *tiers* they represent (Small, Medium, Large, Massive). I should treat them as representative tiers.\n\n3.  **Identify Key Decision Factors:**\n    To choose the right model for a specific task, I need to evaluate based on:\n    *   Task Complexity (What needs to be done?)\n    *   Latency Requirements (How fast does it need to be?)\n    *   Cost Constraints (What's the budget?)\n    *   Accuracy/Quality Needs (How wrong can it be?)\n    *   Context Window (How much data needs processing?)\n    *   Hardware/Infrastructure (What can we run?)\n\n4.  **Develop a Step-by-Step Framework:**\n    *   *Step 1: Task Classification.* Categorize the incoming request.\n    *   *Step 2: Define Constraints.* Set hard limits on latency and cost.\n    *   *Step 3: Capability Mapping.* Match task complexity to model size.\n    *   *Step 4: Cost-Benefit Analysis.* Calculate ROI.\n    *   *Step 5: Testing & Validation.* Empirical evidence.\n    *   *Step 6: Dynamic Routing Logic.* How",
          "reasoning_content": "Here's a thinking process that leads to the suggested guide for choosing between different model sizes in a multi-model gateway:\n\n1.  **Deconstruct the Request:**\n    *   **Task:** Explain step-by-step how to choose between specific model sizes (2B, 4B, 9B, 122B).\n    *   **Context:** Routing tasks in a multi-model gateway (a system that directs incoming requests to the most appropriate model).\n    *   **Goal:** Provide a logical, actionable framework for decision-making.\n    *   **Implicit Need:** The user wants to understand the trade-offs (cost, latency, quality, capability) associated with each model size in the context of *routing*.\n\n2.  **Analyze the Model Sizes:**\n    *   *2B (2 Billion Parameters):* Very small, fast, cheap, low capability. Good for simple tasks, classification, extraction.\n    *   *4B (4 Billion Parameters):* Small, fast, cheap, moderate capability. Good for summarization, simple Q&A.\n    *   *9B (9 Billion Parameters):* Medium, balanced. Good for reasoning, coding, complex instructions.\n    *   *122B (122 Billion Parameters):* Large, slow, expensive, high capability. Good for complex reasoning, creative writing, nuanced understanding, few-shot learning.\n    *   *Note:* The specific numbers (2, 4, 9, 122) look like they might refer to specific open-source families (e.g., Llama, Mistral, Qwen), but the exact numbers aren't as important as the *tiers* they represent (Small, Medium, Large, Massive). I should treat them as representative tiers.\n\n3.  **Identify Key Decision Factors:**\n    To choose the right model for a specific task, I need to evaluate based on:\n    *   Task Complexity (What needs to be done?)\n    *   Latency Requirements (How fast does it need to be?)\n    *   Cost Constraints (What's the budget?)\n    *   Accuracy/Quality Needs (How wrong can it be?)\n    *   Context Window (How much data needs processing?)\n    *   Hardware/Infrastructure (What can we run?)\n\n4.  **Develop a Step-by-Step Framework:**\n    *   *Step 1: Task Classification.* Categorize the incoming request.\n    *   *Step 2: Define Constraints.* Set hard limits on latency and cost.\n    *   *Step 3: Capability Mapping.* Match task complexity to model size.\n    *   *Step 4: Cost-Benefit Analysis.* Calculate ROI.\n    *   *Step 5: Testing & Validation.* Empirical evidence.\n    *   *Step 6: Dynamic Routing Logic.* How"
        }
      }
    }
  ],
  "usage": {
    "completion_tokens": 600,
    "prompt_tokens": 60,
    "total_tokens": 660
  }
}
➜  ~ curl -s "$A3_API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $A3_API_KEY" \
  -d "{
    \"model\": \"$MODEL_122\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"Return exactly READY.\"},
      {\"role\": \"user\", \"content\": \"READY\"}
    ],
    \"temperature\": 0,
    \"max_tokens\": 16,
    \"extra_body\": {
      \"chat_template_kwargs\": {
        \"enable_thinking\": false
      }
    }
  }" | jq -r '.choices[0].message.content // .choices[0].message.reasoning_content // .error.message'
READY
➜  
