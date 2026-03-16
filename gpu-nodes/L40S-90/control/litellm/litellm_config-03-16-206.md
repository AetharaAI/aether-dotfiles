#---------------------------------------
# L40S-90 Primary Models
#---------------------------------------
model_list:

  - model_name: minicpm-v
    litellm_params:
      model: openai/minicpm-v
      api_base: http://minicpm-v:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002


  - model_name: qwen3.5-35b
    litellm_params:
      model: openai/qwen3.5-35b
      api_base: http://qwen35-35b:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

#-----------------------------------------
# L40S-180 VM Models
#-----------------------------------------

# Primary

  - model_name: qwen3.5-122
    litellm_params:
      model: hosted_vllm/qwen3.5-122
      api_base: http://100.79.252.28:8000/v1
      api_key: "sk-aether-master-pro"
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002


#-----------------------------------------
# L40S-90 VM Models
#-----------------------------------------


  - model_name: qwen3.5-9b
    litellm_params:
      model: openai/qwen3.5-9b
      api_base: http://qwen35-9b:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: omnicoder
    litellm_params:
      model: openai/omnicoder
      api_base: http://omnicoder:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: devstral-123b
    litellm_params:
      model: openai/devstral-123b
      api_base: http://devstral-123b:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: qwen3.5-4b
    litellm_params:
      model: openai/qwen3.5-4b
      api_base: http://qwen3.5-4b:8000/v1
      api_key: "EMPTY"
      max_tokens: 768
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: qwen3.5-2b
    litellm_params:
      model: openai/qwen3.5-2b
      api_base: http://qwen3.5-2b:8000/v1
      api_key: "EMPTY"
      max_tokens: 512
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: qwen3.5-9b-h
    litellm_params:
      model: openai/qwen3.5-9b-h
      api_base: http://qwen3.5-9b-h:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: jan-code-4b
    litellm_params:
      model: openai/jan-code-4b
      api_base: http://jan-code-4b:8000/v1
      api_key: "EMPTY"
      max_tokens: 768
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: nanbeige4-3b-thinking
    litellm_params:
      model: openai/nanbeige4-3b-thinking
      api_base: http://nanbeige4-3b-thinking:8000/v1
      api_key: "EMPTY"
      max_tokens: 768
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: minicpm-v
    litellm_params:
      model: openai/minicpm-v
      api_base: http://minicpm-v:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: redqwen-vl
    litellm_params:
      model: openai/redqwen-vl
      api_base: http://redqwen-vl:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: cisco-sec
    litellm_params:
      model: openai/cisco-sec
      api_base: http://cisco-sec:8000/v1
      api_key: "EMPTY"
      max_tokens: 768
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: vulnllm-r-7b
    litellm_params:
      model: openai/vulnllm-r-7b
      api_base: http://vulnllm-r-7b:8000/v1
      api_key: "EMPTY"
      max_tokens: 512
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

  - model_name: phi-4-instruct
    litellm_params:
      model: openai/phi-4-instruct
      api_base: http://phi-4-instruct:8000/v1
      api_key: "EMPTY"
      max_tokens: 1024
      input_cost_per_token: 0.0000001
      output_cost_per_token: 0.0000002

general_settings:
  master_key: sk-aether-sovereign-master-key-2026

  app_id: litellm-gateway
  disable_auth: false
  enable_key_management: true
  database_url: "postgresql://litellm_admin:litellm_admin_2026_infra@100.87.16.38:5432/litellm_db"
  store_model_in_db: true
#  use_redis_transaction_buffer: true
#  redis_url: redis://redis:6379/0

litellm_settings:
  litellm_dashboard: true
  ui: true
  drop_params: true

