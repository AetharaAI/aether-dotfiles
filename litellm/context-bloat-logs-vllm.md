➜  ~ ssh ubuntu@100.94.41.113                  
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-170-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Sat Mar 14 12:21:32 UTC 2026

  System load:           1.32
  Usage of /:            49.1% of 387.48GB
  Memory usage:          4%
  Swap usage:            0%
  Processes:             279
  Users logged in:       1
  IPv4 address for ens3: 51.81.153.226
  IPv6 address for ens3: 2604:2dc0:202:200::29e

  => There are 3 zombie processes.

 * Strictly confined Kubernetes makes edge and IoT secure. Learn how MicroK8s
   just raised the bar for easy, resilient and secure K8s cluster deployment.

   https://ubuntu.com/engage/secure-kubernetes-at-the-edge

Expanded Security Maintenance for Applications is not enabled.

40 updates can be applied immediately.
To see these additional updates run: apt list --upgradable

2 additional security updates can be applied with ESM Apps.
Learn more about enabling ESM Apps service at https://ubuntu.com/esm

New release '24.04.4 LTS' available.
Run 'do-release-upgrade' to upgrade to it.


*** System restart required ***
Last login: Sat Mar 14 11:40:41 2026 from 100.84.158.99
ubuntu@l40s-90-us-west-or-1:~$ docker logs -f vulnlmlm-r-7b
Error response from daemon: No such container: vulnlmlm-r-7b
ubuntu@l40s-90-us-west-or-1:~$ docker logs -f vulnllm-r-7b
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]        █     █     █▄   ▄█
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.17.1rc1.dev126+gbc2c0c86e
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]   █▄█▀ █     █     █     █  model   /models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:233] non-default args: {'model_tag': '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', 'enable_auto_tool_choice': True, 'tool_call_parser': 'hermes', 'host': '0.0.0.0', 'api_key': ['EMPTY'], 'model': '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', 'trust_remote_code': True, 'max_model_len': 4096, 'served_model_name': ['vulnllm-r-7b'], 'generation_config': 'vllm', 'gpu_memory_utilization': 0.28, 'enable_prefix_caching': True, 'max_num_batched_tokens': 4096, 'max_num_seqs': 2, 'enable_chunked_prefill': True}
(APIServer pid=1) INFO 03-14 12:21:32 [model.py:533] Resolved architecture: Qwen2ForCausalLM
(APIServer pid=1) INFO 03-14 12:21:32 [model.py:1580] Using max model len 4096
(APIServer pid=1) INFO 03-14 12:21:32 [scheduler.py:231] Chunked prefill is enabled with max_num_batched_tokens=4096.
(APIServer pid=1) INFO 03-14 12:21:32 [vllm.py:748] Asynchronous scheduling is enabled.
(APIServer pid=1) The tokenizer you are loading from '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit' with an incorrect regex pattern: https://huggingface.co/mistralai/Mistral-Small-3.1-24B-Instruct-2503/discussions/84#69121093e8b480e709447d5e. This will lead to incorrect tokenization. You should set the `fix_mistral_regex=True` flag when loading this tokenizer to fix this issue.
(EngineCore pid=141) INFO 03-14 12:21:38 [core.py:101] Initializing a V1 LLM engine (v0.17.1rc1.dev126+gbc2c0c86e) with config: model='/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', speculative_config=None, tokenizer='/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, tokenizer_revision=None, trust_remote_code=True, dtype=torch.bfloat16, max_seq_len=4096, download_dir=None, load_format=auto, tensor_parallel_size=1, pipeline_parallel_size=1, data_parallel_size=1, decode_context_parallel_size=1, dcp_comm_backend=ag_rs, disable_custom_all_reduce=False, quantization=compressed-tensors, enforce_eager=False, enable_return_routed_experts=False, kv_cache_dtype=auto, device_config=cuda, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='', reasoning_parser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, kv_cache_metrics=False, kv_cache_metrics_sample=0.01, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False), seed=0, served_model_name=vulnllm-r-7b, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'mode': <CompilationMode.VLLM_COMPILE: 3>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'inductor', 'custom_ops': ['none'], 'splitting_ops': ['vllm::unified_attention', 'vllm::unified_attention_with_output', 'vllm::unified_mla_attention', 'vllm::unified_mla_attention_with_output', 'vllm::mamba_mixer2', 'vllm::mamba_mixer', 'vllm::short_conv', 'vllm::linear_attention', 'vllm::plamo2_mamba_mixer', 'vllm::gdn_attention_core', 'vllm::olmo_hybrid_gdn_full_forward', 'vllm::kda_attention', 'vllm::sparse_attn_indexer', 'vllm::rocm_aiter_sparse_attn_indexer', 'vllm::unified_kv_cache_update', 'vllm::unified_mla_kv_cache_update'], 'compile_mm_encoder': False, 'compile_sizes': [], 'compile_ranges_endpoints': [4096], 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.FULL_AND_PIECEWISE: (2, 1)>, 'cudagraph_num_of_warmups': 1, 'cudagraph_capture_sizes': [1, 2, 4], 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': False, 'fuse_act_quant': False, 'fuse_attn_quant': False, 'enable_sp': False, 'fuse_gemm_comms': False, 'fuse_allreduce_rms': False}, 'max_cudagraph_capture_size': 4, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': False}, 'local_cache_dir': None, 'fast_moe_cold_start': True, 'static_all_moe_layers': []}
(EngineCore pid=141) INFO 03-14 12:21:38 [parallel_state.py:1395] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://172.18.0.2:38119 backend=nccl
(EngineCore pid=141) INFO 03-14 12:21:38 [parallel_state.py:1717] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, EP rank N/A, EPLB rank N/A
(EngineCore pid=141) INFO 03-14 12:21:39 [gpu_model_runner.py:4501] Starting to load model /models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit...
(EngineCore pid=141) INFO 03-14 12:21:39 [compressed_tensors_wNa16.py:112] Using MarlinLinearKernel for CompressedTensorsWNA16
(EngineCore pid=141) INFO 03-14 12:21:39 [cuda.py:317] Using FLASH_ATTN attention backend out of potential backends: ['FLASH_ATTN', 'FLASHINFER', 'TRITON_ATTN', 'FLEX_ATTENTION'].
(EngineCore pid=141) INFO 03-14 12:21:39 [flash_attn.py:593] Using FlashAttention version 2
(EngineCore pid=141) <frozen importlib._bootstrap_external>:1301: FutureWarning: The cuda.cudart module is deprecated and will be removed in a future release, please switch to use the cuda.bindings.runtime module instead.
(EngineCore pid=141) <frozen importlib._bootstrap_external>:1301: FutureWarning: The cuda.nvrtc module is deprecated and will be removed in a future release, please switch to use the cuda.bindings.nvrtc module instead.
Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]
Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:03<00:03,  3.15s/it]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:03<00:00,  1.78s/it]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:03<00:00,  1.99s/it]
(EngineCore pid=141) 
(EngineCore pid=141) INFO 03-14 12:21:44 [default_loader.py:293] Loading weights took 4.15 seconds
(EngineCore pid=141) INFO 03-14 12:21:44 [gpu_model_runner.py:4584] Model loading took 8.52 GiB memory and 4.885268 seconds
(EngineCore pid=141) INFO 03-14 12:21:50 [backends.py:988] Using cache directory: /root/.cache/vllm/torch_compile_cache/375d26f633/rank_0_0/backbone for vLLM's torch.compile
(EngineCore pid=141) INFO 03-14 12:21:50 [backends.py:1048] Dynamo bytecode transform time: 5.27 s
(EngineCore pid=141) INFO 03-14 12:21:54 [backends.py:371] Cache the graph of compile range (1, 4096) for later use
(EngineCore pid=141) INFO 03-14 12:21:57 [backends.py:387] Compiling a graph for compile range (1, 4096) takes 6.86 s
(EngineCore pid=141) INFO 03-14 12:21:58 [decorators.py:627] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/23a99217d09d35ef580fbdfc145680db9364557439d1a456cc9f21167376a1c8/rank_0_0/model
(EngineCore pid=141) INFO 03-14 12:21:58 [monitor.py:48] torch.compile took 13.58 s in total
(EngineCore pid=141) INFO 03-14 12:21:59 [monitor.py:76] Initial profiling/warmup run took 1.05 s
(EngineCore pid=141) INFO 03-14 12:22:00 [kv_cache_utils.py:826] Overriding num_gpu_blocks=0 with num_gpu_blocks_override=4
(EngineCore pid=141) INFO 03-14 12:22:00 [gpu_model_runner.py:5625] Profiling CUDA graph memory: PIECEWISE=3 (largest=4), FULL=2 (largest=2)
(EngineCore pid=141) INFO 03-14 12:22:01 [gpu_model_runner.py:5704] Estimated CUDA graph memory: 0.04 GiB total
(EngineCore pid=141) INFO 03-14 12:22:02 [gpu_worker.py:452] Available KV cache memory: 2.73 GiB
(EngineCore pid=141) INFO 03-14 12:22:02 [gpu_worker.py:486] In v0.19, CUDA graph memory profiling will be enabled by default (VLLM_MEMORY_PROFILER_ESTIMATE_CUDAGRAPHS=1), which more accurately accounts for CUDA graph memory during KV cache allocation. To try it now, set VLLM_MEMORY_PROFILER_ESTIMATE_CUDAGRAPHS=1 and increase --gpu-memory-utilization from 0.2800 to 0.2809 to maintain the same effective KV cache size.
(EngineCore pid=141) INFO 03-14 12:22:02 [kv_cache_utils.py:1316] GPU KV cache size: 51,040 tokens
(EngineCore pid=141) INFO 03-14 12:22:02 [kv_cache_utils.py:1321] Maximum concurrency for 4,096 tokens per request: 12.46x
Capturing CUDA graphs (mixed prefill-decode, PIECEWISE): 100%|██████████| 3/3 [00:00<00:00, 41.98it/s]
Capturing CUDA graphs (decode, FULL): 100%|██████████| 2/2 [00:00<00:00, 49.20it/s]
(EngineCore pid=141) INFO 03-14 12:22:03 [gpu_model_runner.py:5764] Graph capturing finished in 1 secs, took 0.03 GiB
(EngineCore pid=141) INFO 03-14 12:22:03 [gpu_worker.py:614] CUDA graph pool memory: 0.03 GiB (actual), 0.04 GiB (estimated), difference: 0.01 GiB (50.0%).
(EngineCore pid=141) INFO 03-14 12:22:03 [core.py:279] init engine (profile, create kv cache, warmup model) took 18.26 seconds
(EngineCore pid=141) The tokenizer you are loading from '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit' with an incorrect regex pattern: https://huggingface.co/mistralai/Mistral-Small-3.1-24B-Instruct-2503/discussions/84#69121093e8b480e709447d5e. This will lead to incorrect tokenization. You should set the `fix_mistral_regex=True` flag when loading this tokenizer to fix this issue.
(EngineCore pid=141) INFO 03-14 12:22:04 [vllm.py:748] Asynchronous scheduling is enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [api_server.py:569] Supported tasks: ['generate']
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [base.py:180] Warming up chat template processing...
(APIServer pid=1) The tokenizer you are loading from '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit' with an incorrect regex pattern: https://huggingface.co/mistralai/Mistral-Small-3.1-24B-Instruct-2503/discussions/84#69121093e8b480e709447d5e. This will lead to incorrect tokenization. You should set the `fix_mistral_regex=True` flag when loading this tokenizer to fix this issue.
(APIServer pid=1) INFO 03-14 12:22:04 [hf.py:318] Detected the chat template content format to be 'string'. You can set `--chat-template-content-format` to override this.
(APIServer pid=1) INFO 03-14 12:22:04 [base.py:186] Chat template warmup completed in 0.337s
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [api_server.py:573] Starting vLLM server on http://0.0.0.0:8000
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:36] Available routes are:
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /openapi.json, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /docs, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /docs/oauth2-redirect, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /redoc, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /tokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /detokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /load, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /version, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /health, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /metrics, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/models, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /ping, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /ping, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /invocations, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/chat/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/responses, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/responses/{response_id}, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/responses/{response_id}/cancel, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/messages, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/messages/count_tokens, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /inference/v1/generate, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /scale_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /is_scaling_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/chat/completions/render, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/completions/render, Methods: POST
(APIServer pid=1) INFO:     Started server process [1]
(APIServer pid=1) INFO:     Waiting for application startup.
(APIServer pid=1) INFO:     Application startup complete.
(APIServer pid=1) INFO:     127.0.0.1:56166 - "GET /v1/models HTTP/1.1" 200 OK
^Cubuntu@l40s-90-us-west-or-1:~$ docker logs -f minicpm-v
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]        █     █     █▄   ▄█
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.17.1rc1.dev126+gbc2c0c86e
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]   █▄█▀ █     █     █     █  model   /models/vision/openbmb/MiniCPM-V-4_5-AWQ
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:233] non-default args: {'model_tag': '/models/vision/openbmb/MiniCPM-V-4_5-AWQ', 'enable_auto_tool_choice': True, 'tool_call_parser': 'hermes', 'api_key': ['EMPTY'], 'model': '/models/vision/openbmb/MiniCPM-V-4_5-AWQ', 'trust_remote_code': True, 'max_model_len': 8192, 'enforce_eager': True, 'served_model_name': ['minicpm-v'], 'generation_config': 'vllm', 'gpu_memory_utilization': 0.67, 'enable_prefix_caching': True, 'limit_mm_per_prompt': {'image': 1, 'video': 1}, 'max_num_batched_tokens': 8192, 'max_num_seqs': 2}
(APIServer pid=1) INFO 03-14 12:22:23 [model.py:533] Resolved architecture: MiniCPMV
(APIServer pid=1) INFO 03-14 12:22:23 [model.py:1580] Using max model len 8192
(APIServer pid=1) INFO 03-14 12:22:23 [awq_marlin.py:162] The model is convertible to awq_marlin during runtime. Using awq_marlin kernel.
(APIServer pid=1) INFO 03-14 12:22:23 [scheduler.py:231] Chunked prefill is enabled with max_num_batched_tokens=8192.
(APIServer pid=1) INFO 03-14 12:22:23 [vllm.py:748] Asynchronous scheduling is enabled.
(APIServer pid=1) WARNING 03-14 12:22:23 [vllm.py:782] Enforce eager set, disabling torch.compile and CUDAGraphs. This is equivalent to setting -cc.mode=none -cc.cudagraph_mode=none
(APIServer pid=1) WARNING 03-14 12:22:23 [vllm.py:793] Inductor compilation was disabled by user settings, optimizations settings that are only active during inductor compilation will be ignored.
(APIServer pid=1) INFO 03-14 12:22:23 [vllm.py:958] Cudagraph is disabled under eager mode
(APIServer pid=1) INFO 03-14 12:22:23 [compilation.py:289] Enabled custom fusions: norm_quant, act_quant
(APIServer pid=1) /usr/local/lib/python3.12/dist-packages/transformers/models/auto/image_processing_auto.py:647: FutureWarning: The image_processor_class argument is deprecated and will be removed in v4.42. Please use `slow_image_processor_class`, or `fast_image_processor_class` instead
(APIServer pid=1)   warnings.warn(
(APIServer pid=1) Using a slow image processor as `use_fast` is unset and a slow processor was saved with this model. `use_fast=True` will be the default behavior in v4.52, even if the model was saved with a slow processor. This will result in minor differences in outputs. You'll still be able to use a slow processor with `use_fast=False`.
(EngineCore pid=137) INFO 03-14 12:22:34 [core.py:101] Initializing a V1 LLM engine (v0.17.1rc1.dev126+gbc2c0c86e) with config: model='/models/vision/openbmb/MiniCPM-V-4_5-AWQ', speculative_config=None, tokenizer='/models/vision/openbmb/MiniCPM-V-4_5-AWQ', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, tokenizer_revision=None, trust_remote_code=True, dtype=torch.bfloat16, max_seq_len=8192, download_dir=None, load_format=auto, tensor_parallel_size=1, pipeline_parallel_size=1, data_parallel_size=1, decode_context_parallel_size=1, dcp_comm_backend=ag_rs, disable_custom_all_reduce=False, quantization=awq_marlin, enforce_eager=True, enable_return_routed_experts=False, kv_cache_dtype=auto, device_config=cuda, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='', reasoning_parser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, kv_cache_metrics=False, kv_cache_metrics_sample=0.01, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False), seed=0, served_model_name=minicpm-v, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'mode': <CompilationMode.NONE: 0>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'inductor', 'custom_ops': ['all'], 'splitting_ops': [], 'compile_mm_encoder': False, 'compile_sizes': [], 'compile_ranges_endpoints': [8192], 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.NONE: 0>, 'cudagraph_num_of_warmups': 0, 'cudagraph_capture_sizes': [], 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': True, 'fuse_act_quant': True, 'fuse_attn_quant': False, 'enable_sp': False, 'fuse_gemm_comms': False, 'fuse_allreduce_rms': False}, 'max_cudagraph_capture_size': 0, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': False}, 'local_cache_dir': None, 'fast_moe_cold_start': True, 'static_all_moe_layers': []}
(EngineCore pid=137) INFO 03-14 12:22:35 [parallel_state.py:1395] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://172.18.0.5:33123 backend=nccl
(EngineCore pid=137) INFO 03-14 12:22:35 [parallel_state.py:1717] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, EP rank N/A, EPLB rank N/A
(EngineCore pid=137) /usr/local/lib/python3.12/dist-packages/transformers/models/auto/image_processing_auto.py:647: FutureWarning: The image_processor_class argument is deprecated and will be removed in v4.42. Please use `slow_image_processor_class`, or `fast_image_processor_class` instead
(EngineCore pid=137)   warnings.warn(
(EngineCore pid=137) Using a slow image processor as `use_fast` is unset and a slow processor was saved with this model. `use_fast=True` will be the default behavior in v4.52, even if the model was saved with a slow processor. This will result in minor differences in outputs. You'll still be able to use a slow processor with `use_fast=False`.
(EngineCore pid=137) INFO 03-14 12:22:40 [gpu_model_runner.py:4501] Starting to load model /models/vision/openbmb/MiniCPM-V-4_5-AWQ...
(EngineCore pid=137) INFO 03-14 12:22:41 [cuda.py:317] Using FLASH_ATTN attention backend out of potential backends: ['FLASH_ATTN', 'FLASHINFER', 'TRITON_ATTN', 'FLEX_ATTENTION'].
(EngineCore pid=137) INFO 03-14 12:22:41 [flash_attn.py:593] Using FlashAttention version 2
(EngineCore pid=137) INFO 03-14 12:22:41 [cuda.py:373] Using backend AttentionBackendEnum.FLASH_ATTN for vit attention
(EngineCore pid=137) INFO 03-14 12:22:41 [mm_encoder_attention.py:230] Using AttentionBackendEnum.FLASH_ATTN for MMEncoderAttention.
Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]
Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:00<00:00,  1.37it/s]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:01<00:00,  1.54it/s]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:01<00:00,  1.52it/s]
(EngineCore pid=137) 
(EngineCore pid=137) INFO 03-14 12:22:43 [default_loader.py:293] Loading weights took 1.42 seconds
(EngineCore pid=137) INFO 03-14 12:22:44 [gpu_model_runner.py:4584] Model loading took 6.97 GiB memory and 2.756007 seconds
(EngineCore pid=137) INFO 03-14 12:22:44 [gpu_model_runner.py:5506] Encoder cache will be initialized with a budget of 8192 tokens, and profiled with 2 video items of the maximum feature size.
(EngineCore pid=137) INFO 03-14 12:22:46 [gpu_worker.py:452] Available KV cache memory: 20.97 GiB
(EngineCore pid=137) INFO 03-14 12:22:46 [kv_cache_utils.py:1316] GPU KV cache size: 152,672 tokens
(EngineCore pid=137) INFO 03-14 12:22:46 [kv_cache_utils.py:1321] Maximum concurrency for 8,192 tokens per request: 18.64x
(EngineCore pid=137) INFO 03-14 12:22:46 [core.py:279] init engine (profile, create kv cache, warmup model) took 2.36 seconds
(EngineCore pid=137) INFO 03-14 12:22:47 [vllm.py:748] Asynchronous scheduling is enabled.
(EngineCore pid=137) WARNING 03-14 12:22:47 [vllm.py:782] Enforce eager set, disabling torch.compile and CUDAGraphs. This is equivalent to setting -cc.mode=none -cc.cudagraph_mode=none
(EngineCore pid=137) WARNING 03-14 12:22:47 [vllm.py:793] Inductor compilation was disabled by user settings, optimizations settings that are only active during inductor compilation will be ignored.
(EngineCore pid=137) INFO 03-14 12:22:47 [vllm.py:958] Cudagraph is disabled under eager mode
(EngineCore pid=137) INFO 03-14 12:22:47 [compilation.py:289] Enabled custom fusions: norm_quant, act_quant
(APIServer pid=1) INFO 03-14 12:22:47 [api_server.py:569] Supported tasks: ['generate']
(APIServer pid=1) INFO 03-14 12:22:47 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:47 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:47 [base.py:180] Warming up chat template processing...
(APIServer pid=1) INFO 03-14 12:22:48 [hf.py:318] Detected the chat template content format to be 'string'. You can set `--chat-template-content-format` to override this.
(APIServer pid=1) INFO 03-14 12:22:48 [base.py:186] Chat template warmup completed in 0.783s
(APIServer pid=1) INFO 03-14 12:22:48 [base.py:199] Warming up multi-modal processing...
(APIServer pid=1) INFO 03-14 12:22:53 [base.py:213] Multi-modal warmup completed in 4.519s
(APIServer pid=1) INFO 03-14 12:22:53 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:53 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:53 [api_server.py:573] Starting vLLM server on http://0.0.0.0:8000
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:36] Available routes are:
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /openapi.json, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /docs, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /docs/oauth2-redirect, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /redoc, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /tokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /detokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /load, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /version, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /health, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /metrics, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/models, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /ping, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /ping, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /invocations, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/chat/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/responses, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/responses/{response_id}, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/responses/{response_id}/cancel, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/messages, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/messages/count_tokens, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /inference/v1/generate, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /scale_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /is_scaling_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/chat/completions/render, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/completions/render, Methods: POST
(APIServer pid=1) INFO:     Started server process [1]
(APIServer pid=1) INFO:     Waiting for application startup.
(APIServer pid=1) INFO:     Application startup complete.
^Cubuntu@l40s-90-us-west-or-1:~$ docker logs -f vulnllm-r-7b
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]        █     █     █▄   ▄█
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.17.1rc1.dev126+gbc2c0c86e
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]   █▄█▀ █     █     █     █  model   /models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:21:26 [utils.py:233] non-default args: {'model_tag': '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', 'enable_auto_tool_choice': True, 'tool_call_parser': 'hermes', 'host': '0.0.0.0', 'api_key': ['EMPTY'], 'model': '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', 'trust_remote_code': True, 'max_model_len': 4096, 'served_model_name': ['vulnllm-r-7b'], 'generation_config': 'vllm', 'gpu_memory_utilization': 0.28, 'enable_prefix_caching': True, 'max_num_batched_tokens': 4096, 'max_num_seqs': 2, 'enable_chunked_prefill': True}
(APIServer pid=1) INFO 03-14 12:21:32 [model.py:533] Resolved architecture: Qwen2ForCausalLM
(APIServer pid=1) INFO 03-14 12:21:32 [model.py:1580] Using max model len 4096
(APIServer pid=1) INFO 03-14 12:21:32 [scheduler.py:231] Chunked prefill is enabled with max_num_batched_tokens=4096.
(APIServer pid=1) INFO 03-14 12:21:32 [vllm.py:748] Asynchronous scheduling is enabled.
(APIServer pid=1) The tokenizer you are loading from '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit' with an incorrect regex pattern: https://huggingface.co/mistralai/Mistral-Small-3.1-24B-Instruct-2503/discussions/84#69121093e8b480e709447d5e. This will lead to incorrect tokenization. You should set the `fix_mistral_regex=True` flag when loading this tokenizer to fix this issue.
(EngineCore pid=141) INFO 03-14 12:21:38 [core.py:101] Initializing a V1 LLM engine (v0.17.1rc1.dev126+gbc2c0c86e) with config: model='/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', speculative_config=None, tokenizer='/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, tokenizer_revision=None, trust_remote_code=True, dtype=torch.bfloat16, max_seq_len=4096, download_dir=None, load_format=auto, tensor_parallel_size=1, pipeline_parallel_size=1, data_parallel_size=1, decode_context_parallel_size=1, dcp_comm_backend=ag_rs, disable_custom_all_reduce=False, quantization=compressed-tensors, enforce_eager=False, enable_return_routed_experts=False, kv_cache_dtype=auto, device_config=cuda, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='', reasoning_parser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, kv_cache_metrics=False, kv_cache_metrics_sample=0.01, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False), seed=0, served_model_name=vulnllm-r-7b, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'mode': <CompilationMode.VLLM_COMPILE: 3>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'inductor', 'custom_ops': ['none'], 'splitting_ops': ['vllm::unified_attention', 'vllm::unified_attention_with_output', 'vllm::unified_mla_attention', 'vllm::unified_mla_attention_with_output', 'vllm::mamba_mixer2', 'vllm::mamba_mixer', 'vllm::short_conv', 'vllm::linear_attention', 'vllm::plamo2_mamba_mixer', 'vllm::gdn_attention_core', 'vllm::olmo_hybrid_gdn_full_forward', 'vllm::kda_attention', 'vllm::sparse_attn_indexer', 'vllm::rocm_aiter_sparse_attn_indexer', 'vllm::unified_kv_cache_update', 'vllm::unified_mla_kv_cache_update'], 'compile_mm_encoder': False, 'compile_sizes': [], 'compile_ranges_endpoints': [4096], 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.FULL_AND_PIECEWISE: (2, 1)>, 'cudagraph_num_of_warmups': 1, 'cudagraph_capture_sizes': [1, 2, 4], 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': False, 'fuse_act_quant': False, 'fuse_attn_quant': False, 'enable_sp': False, 'fuse_gemm_comms': False, 'fuse_allreduce_rms': False}, 'max_cudagraph_capture_size': 4, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': False}, 'local_cache_dir': None, 'fast_moe_cold_start': True, 'static_all_moe_layers': []}
(EngineCore pid=141) INFO 03-14 12:21:38 [parallel_state.py:1395] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://172.18.0.2:38119 backend=nccl
(EngineCore pid=141) INFO 03-14 12:21:38 [parallel_state.py:1717] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, EP rank N/A, EPLB rank N/A
(EngineCore pid=141) INFO 03-14 12:21:39 [gpu_model_runner.py:4501] Starting to load model /models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit...
(EngineCore pid=141) INFO 03-14 12:21:39 [compressed_tensors_wNa16.py:112] Using MarlinLinearKernel for CompressedTensorsWNA16
(EngineCore pid=141) INFO 03-14 12:21:39 [cuda.py:317] Using FLASH_ATTN attention backend out of potential backends: ['FLASH_ATTN', 'FLASHINFER', 'TRITON_ATTN', 'FLEX_ATTENTION'].
(EngineCore pid=141) INFO 03-14 12:21:39 [flash_attn.py:593] Using FlashAttention version 2
(EngineCore pid=141) <frozen importlib._bootstrap_external>:1301: FutureWarning: The cuda.cudart module is deprecated and will be removed in a future release, please switch to use the cuda.bindings.runtime module instead.
(EngineCore pid=141) <frozen importlib._bootstrap_external>:1301: FutureWarning: The cuda.nvrtc module is deprecated and will be removed in a future release, please switch to use the cuda.bindings.nvrtc module instead.
Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]
Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:03<00:03,  3.15s/it]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:03<00:00,  1.78s/it]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:03<00:00,  1.99s/it]
(EngineCore pid=141) 
(EngineCore pid=141) INFO 03-14 12:21:44 [default_loader.py:293] Loading weights took 4.15 seconds
(EngineCore pid=141) INFO 03-14 12:21:44 [gpu_model_runner.py:4584] Model loading took 8.52 GiB memory and 4.885268 seconds
(EngineCore pid=141) INFO 03-14 12:21:50 [backends.py:988] Using cache directory: /root/.cache/vllm/torch_compile_cache/375d26f633/rank_0_0/backbone for vLLM's torch.compile
(EngineCore pid=141) INFO 03-14 12:21:50 [backends.py:1048] Dynamo bytecode transform time: 5.27 s
(EngineCore pid=141) INFO 03-14 12:21:54 [backends.py:371] Cache the graph of compile range (1, 4096) for later use
(EngineCore pid=141) INFO 03-14 12:21:57 [backends.py:387] Compiling a graph for compile range (1, 4096) takes 6.86 s
(EngineCore pid=141) INFO 03-14 12:21:58 [decorators.py:627] saved AOT compiled function to /root/.cache/vllm/torch_compile_cache/torch_aot_compile/23a99217d09d35ef580fbdfc145680db9364557439d1a456cc9f21167376a1c8/rank_0_0/model
(EngineCore pid=141) INFO 03-14 12:21:58 [monitor.py:48] torch.compile took 13.58 s in total
(EngineCore pid=141) INFO 03-14 12:21:59 [monitor.py:76] Initial profiling/warmup run took 1.05 s
(EngineCore pid=141) INFO 03-14 12:22:00 [kv_cache_utils.py:826] Overriding num_gpu_blocks=0 with num_gpu_blocks_override=4
(EngineCore pid=141) INFO 03-14 12:22:00 [gpu_model_runner.py:5625] Profiling CUDA graph memory: PIECEWISE=3 (largest=4), FULL=2 (largest=2)
(EngineCore pid=141) INFO 03-14 12:22:01 [gpu_model_runner.py:5704] Estimated CUDA graph memory: 0.04 GiB total
(EngineCore pid=141) INFO 03-14 12:22:02 [gpu_worker.py:452] Available KV cache memory: 2.73 GiB
(EngineCore pid=141) INFO 03-14 12:22:02 [gpu_worker.py:486] In v0.19, CUDA graph memory profiling will be enabled by default (VLLM_MEMORY_PROFILER_ESTIMATE_CUDAGRAPHS=1), which more accurately accounts for CUDA graph memory during KV cache allocation. To try it now, set VLLM_MEMORY_PROFILER_ESTIMATE_CUDAGRAPHS=1 and increase --gpu-memory-utilization from 0.2800 to 0.2809 to maintain the same effective KV cache size.
(EngineCore pid=141) INFO 03-14 12:22:02 [kv_cache_utils.py:1316] GPU KV cache size: 51,040 tokens
(EngineCore pid=141) INFO 03-14 12:22:02 [kv_cache_utils.py:1321] Maximum concurrency for 4,096 tokens per request: 12.46x
Capturing CUDA graphs (mixed prefill-decode, PIECEWISE): 100%|██████████| 3/3 [00:00<00:00, 41.98it/s]
Capturing CUDA graphs (decode, FULL): 100%|██████████| 2/2 [00:00<00:00, 49.20it/s]
(EngineCore pid=141) INFO 03-14 12:22:03 [gpu_model_runner.py:5764] Graph capturing finished in 1 secs, took 0.03 GiB
(EngineCore pid=141) INFO 03-14 12:22:03 [gpu_worker.py:614] CUDA graph pool memory: 0.03 GiB (actual), 0.04 GiB (estimated), difference: 0.01 GiB (50.0%).
(EngineCore pid=141) INFO 03-14 12:22:03 [core.py:279] init engine (profile, create kv cache, warmup model) took 18.26 seconds
(EngineCore pid=141) The tokenizer you are loading from '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit' with an incorrect regex pattern: https://huggingface.co/mistralai/Mistral-Small-3.1-24B-Instruct-2503/discussions/84#69121093e8b480e709447d5e. This will lead to incorrect tokenization. You should set the `fix_mistral_regex=True` flag when loading this tokenizer to fix this issue.
(EngineCore pid=141) INFO 03-14 12:22:04 [vllm.py:748] Asynchronous scheduling is enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [api_server.py:569] Supported tasks: ['generate']
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [base.py:180] Warming up chat template processing...
(APIServer pid=1) The tokenizer you are loading from '/models/llm/cyankiwi/VulnLLM-R-7B-AWQ-8bit' with an incorrect regex pattern: https://huggingface.co/mistralai/Mistral-Small-3.1-24B-Instruct-2503/discussions/84#69121093e8b480e709447d5e. This will lead to incorrect tokenization. You should set the `fix_mistral_regex=True` flag when loading this tokenizer to fix this issue.
(APIServer pid=1) INFO 03-14 12:22:04 [hf.py:318] Detected the chat template content format to be 'string'. You can set `--chat-template-content-format` to override this.
(APIServer pid=1) INFO 03-14 12:22:04 [base.py:186] Chat template warmup completed in 0.337s
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:04 [api_server.py:573] Starting vLLM server on http://0.0.0.0:8000
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:36] Available routes are:
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /openapi.json, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /docs, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /docs/oauth2-redirect, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /redoc, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /tokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /detokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /load, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /version, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /health, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /metrics, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/models, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /ping, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /ping, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /invocations, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/chat/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/responses, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/responses/{response_id}, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/responses/{response_id}/cancel, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/messages, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/messages/count_tokens, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /inference/v1/generate, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /scale_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /is_scaling_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/chat/completions/render, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:04 [launcher.py:45] Route: /v1/completions/render, Methods: POST
(APIServer pid=1) INFO:     Started server process [1]
(APIServer pid=1) INFO:     Waiting for application startup.
(APIServer pid=1) INFO:     Application startup complete.
(APIServer pid=1) INFO:     127.0.0.1:56166 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:54960 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:34844 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45174 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48322 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45420 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48250 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:49150 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:37852 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:34128 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48434 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:52264 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45554 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45354 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:57254 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48600 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45312 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:59960 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:39342 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:47370 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:35248 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:54578 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45140 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:56174 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:34566 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:57200 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:52562 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48596 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:54168 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:33398 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:42616 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48864 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:39986 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:34854 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:49372 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:42852 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     172.18.0.4:60434 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 41337 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=41337)
(APIServer pid=1) INFO:     127.0.0.1:34210 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     172.18.0.4:40174 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 41337 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=41337)
(APIServer pid=1) INFO:     172.18.0.4:40178 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 41337 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=41337)
(APIServer pid=1) INFO:     172.18.0.4:41628 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 41337 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=41337)
(APIServer pid=1) INFO:     127.0.0.1:59062 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     172.18.0.4:51294 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 21154 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=21154)
(APIServer pid=1) INFO:     172.18.0.4:51304 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 21154 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=21154)
(APIServer pid=1) INFO:     172.18.0.4:49002 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 21154 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=21154)
(APIServer pid=1) INFO:     127.0.0.1:39942 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     172.18.0.4:49014 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 424, in _tokenize_singleton_prompt_async
(APIServer pid=1)     prompt = params.apply_pre_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 347, in apply_pre_tokenization
(APIServer pid=1)     prompt["prompt"] = self._validate_text(tokenizer, prompt["prompt"])
(APIServer pid=1)                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 332, in _validate_text
(APIServer pid=1)     text = validator(tokenizer, text)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 307, in _text_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 4096 tokens. However, you requested 4096 output tokens and your prompt contains 21154 characters (more than 0 characters, which is the upper bound for 0 input tokens). Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_text, value=21154)
(APIServer pid=1) INFO:     127.0.0.1:49598 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45198 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:47514 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:39514 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:35260 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:38998 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:52500 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:51922 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:39710 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:48540 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45676 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:41164 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:40396 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:56800 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:45400 - "GET /v1/models HTTP/1.1" 200 OK
(APIServer pid=1) INFO:     127.0.0.1:39064 - "GET /v1/models HTTP/1.1" 200 OK
^Cubuntu@l40s-90-us-west-or-1:~$ docker logs -f minicpm-v
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]        █     █     █▄   ▄█
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.17.1rc1.dev126+gbc2c0c86e
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]   █▄█▀ █     █     █     █  model   /models/vision/openbmb/MiniCPM-V-4_5-AWQ
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:297] 
(APIServer pid=1) INFO 03-14 12:22:17 [utils.py:233] non-default args: {'model_tag': '/models/vision/openbmb/MiniCPM-V-4_5-AWQ', 'enable_auto_tool_choice': True, 'tool_call_parser': 'hermes', 'api_key': ['EMPTY'], 'model': '/models/vision/openbmb/MiniCPM-V-4_5-AWQ', 'trust_remote_code': True, 'max_model_len': 8192, 'enforce_eager': True, 'served_model_name': ['minicpm-v'], 'generation_config': 'vllm', 'gpu_memory_utilization': 0.67, 'enable_prefix_caching': True, 'limit_mm_per_prompt': {'image': 1, 'video': 1}, 'max_num_batched_tokens': 8192, 'max_num_seqs': 2}
(APIServer pid=1) INFO 03-14 12:22:23 [model.py:533] Resolved architecture: MiniCPMV
(APIServer pid=1) INFO 03-14 12:22:23 [model.py:1580] Using max model len 8192
(APIServer pid=1) INFO 03-14 12:22:23 [awq_marlin.py:162] The model is convertible to awq_marlin during runtime. Using awq_marlin kernel.
(APIServer pid=1) INFO 03-14 12:22:23 [scheduler.py:231] Chunked prefill is enabled with max_num_batched_tokens=8192.
(APIServer pid=1) INFO 03-14 12:22:23 [vllm.py:748] Asynchronous scheduling is enabled.
(APIServer pid=1) WARNING 03-14 12:22:23 [vllm.py:782] Enforce eager set, disabling torch.compile and CUDAGraphs. This is equivalent to setting -cc.mode=none -cc.cudagraph_mode=none
(APIServer pid=1) WARNING 03-14 12:22:23 [vllm.py:793] Inductor compilation was disabled by user settings, optimizations settings that are only active during inductor compilation will be ignored.
(APIServer pid=1) INFO 03-14 12:22:23 [vllm.py:958] Cudagraph is disabled under eager mode
(APIServer pid=1) INFO 03-14 12:22:23 [compilation.py:289] Enabled custom fusions: norm_quant, act_quant
(APIServer pid=1) /usr/local/lib/python3.12/dist-packages/transformers/models/auto/image_processing_auto.py:647: FutureWarning: The image_processor_class argument is deprecated and will be removed in v4.42. Please use `slow_image_processor_class`, or `fast_image_processor_class` instead
(APIServer pid=1)   warnings.warn(
(APIServer pid=1) Using a slow image processor as `use_fast` is unset and a slow processor was saved with this model. `use_fast=True` will be the default behavior in v4.52, even if the model was saved with a slow processor. This will result in minor differences in outputs. You'll still be able to use a slow processor with `use_fast=False`.
(EngineCore pid=137) INFO 03-14 12:22:34 [core.py:101] Initializing a V1 LLM engine (v0.17.1rc1.dev126+gbc2c0c86e) with config: model='/models/vision/openbmb/MiniCPM-V-4_5-AWQ', speculative_config=None, tokenizer='/models/vision/openbmb/MiniCPM-V-4_5-AWQ', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, tokenizer_revision=None, trust_remote_code=True, dtype=torch.bfloat16, max_seq_len=8192, download_dir=None, load_format=auto, tensor_parallel_size=1, pipeline_parallel_size=1, data_parallel_size=1, decode_context_parallel_size=1, dcp_comm_backend=ag_rs, disable_custom_all_reduce=False, quantization=awq_marlin, enforce_eager=True, enable_return_routed_experts=False, kv_cache_dtype=auto, device_config=cuda, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='', reasoning_parser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, kv_cache_metrics=False, kv_cache_metrics_sample=0.01, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False), seed=0, served_model_name=minicpm-v, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'mode': <CompilationMode.NONE: 0>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'inductor', 'custom_ops': ['all'], 'splitting_ops': [], 'compile_mm_encoder': False, 'compile_sizes': [], 'compile_ranges_endpoints': [8192], 'inductor_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.NONE: 0>, 'cudagraph_num_of_warmups': 0, 'cudagraph_capture_sizes': [], 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': True, 'fuse_act_quant': True, 'fuse_attn_quant': False, 'enable_sp': False, 'fuse_gemm_comms': False, 'fuse_allreduce_rms': False}, 'max_cudagraph_capture_size': 0, 'dynamic_shapes_config': {'type': <DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': False}, 'local_cache_dir': None, 'fast_moe_cold_start': True, 'static_all_moe_layers': []}
(EngineCore pid=137) INFO 03-14 12:22:35 [parallel_state.py:1395] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://172.18.0.5:33123 backend=nccl
(EngineCore pid=137) INFO 03-14 12:22:35 [parallel_state.py:1717] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, EP rank N/A, EPLB rank N/A
(EngineCore pid=137) /usr/local/lib/python3.12/dist-packages/transformers/models/auto/image_processing_auto.py:647: FutureWarning: The image_processor_class argument is deprecated and will be removed in v4.42. Please use `slow_image_processor_class`, or `fast_image_processor_class` instead
(EngineCore pid=137)   warnings.warn(
(EngineCore pid=137) Using a slow image processor as `use_fast` is unset and a slow processor was saved with this model. `use_fast=True` will be the default behavior in v4.52, even if the model was saved with a slow processor. This will result in minor differences in outputs. You'll still be able to use a slow processor with `use_fast=False`.
(EngineCore pid=137) INFO 03-14 12:22:40 [gpu_model_runner.py:4501] Starting to load model /models/vision/openbmb/MiniCPM-V-4_5-AWQ...
(EngineCore pid=137) INFO 03-14 12:22:41 [cuda.py:317] Using FLASH_ATTN attention backend out of potential backends: ['FLASH_ATTN', 'FLASHINFER', 'TRITON_ATTN', 'FLEX_ATTENTION'].
(EngineCore pid=137) INFO 03-14 12:22:41 [flash_attn.py:593] Using FlashAttention version 2
(EngineCore pid=137) INFO 03-14 12:22:41 [cuda.py:373] Using backend AttentionBackendEnum.FLASH_ATTN for vit attention
(EngineCore pid=137) INFO 03-14 12:22:41 [mm_encoder_attention.py:230] Using AttentionBackendEnum.FLASH_ATTN for MMEncoderAttention.
Loading safetensors checkpoint shards:   0% Completed | 0/2 [00:00<?, ?it/s]
Loading safetensors checkpoint shards:  50% Completed | 1/2 [00:00<00:00,  1.37it/s]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:01<00:00,  1.54it/s]
Loading safetensors checkpoint shards: 100% Completed | 2/2 [00:01<00:00,  1.52it/s]
(EngineCore pid=137) 
(EngineCore pid=137) INFO 03-14 12:22:43 [default_loader.py:293] Loading weights took 1.42 seconds
(EngineCore pid=137) INFO 03-14 12:22:44 [gpu_model_runner.py:4584] Model loading took 6.97 GiB memory and 2.756007 seconds
(EngineCore pid=137) INFO 03-14 12:22:44 [gpu_model_runner.py:5506] Encoder cache will be initialized with a budget of 8192 tokens, and profiled with 2 video items of the maximum feature size.
(EngineCore pid=137) INFO 03-14 12:22:46 [gpu_worker.py:452] Available KV cache memory: 20.97 GiB
(EngineCore pid=137) INFO 03-14 12:22:46 [kv_cache_utils.py:1316] GPU KV cache size: 152,672 tokens
(EngineCore pid=137) INFO 03-14 12:22:46 [kv_cache_utils.py:1321] Maximum concurrency for 8,192 tokens per request: 18.64x
(EngineCore pid=137) INFO 03-14 12:22:46 [core.py:279] init engine (profile, create kv cache, warmup model) took 2.36 seconds
(EngineCore pid=137) INFO 03-14 12:22:47 [vllm.py:748] Asynchronous scheduling is enabled.
(EngineCore pid=137) WARNING 03-14 12:22:47 [vllm.py:782] Enforce eager set, disabling torch.compile and CUDAGraphs. This is equivalent to setting -cc.mode=none -cc.cudagraph_mode=none
(EngineCore pid=137) WARNING 03-14 12:22:47 [vllm.py:793] Inductor compilation was disabled by user settings, optimizations settings that are only active during inductor compilation will be ignored.
(EngineCore pid=137) INFO 03-14 12:22:47 [vllm.py:958] Cudagraph is disabled under eager mode
(EngineCore pid=137) INFO 03-14 12:22:47 [compilation.py:289] Enabled custom fusions: norm_quant, act_quant
(APIServer pid=1) INFO 03-14 12:22:47 [api_server.py:569] Supported tasks: ['generate']
(APIServer pid=1) INFO 03-14 12:22:47 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:47 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:47 [base.py:180] Warming up chat template processing...
(APIServer pid=1) INFO 03-14 12:22:48 [hf.py:318] Detected the chat template content format to be 'string'. You can set `--chat-template-content-format` to override this.
(APIServer pid=1) INFO 03-14 12:22:48 [base.py:186] Chat template warmup completed in 0.783s
(APIServer pid=1) INFO 03-14 12:22:48 [base.py:199] Warming up multi-modal processing...
(APIServer pid=1) INFO 03-14 12:22:53 [base.py:213] Multi-modal warmup completed in 4.519s
(APIServer pid=1) INFO 03-14 12:22:53 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:53 [parser_manager.py:202] "auto" tool choice has been enabled.
(APIServer pid=1) INFO 03-14 12:22:53 [api_server.py:573] Starting vLLM server on http://0.0.0.0:8000
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:36] Available routes are:
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /openapi.json, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /docs, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /docs/oauth2-redirect, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /redoc, Methods: GET, HEAD
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /tokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /detokenize, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /load, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /version, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /health, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /metrics, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/models, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /ping, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /ping, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /invocations, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/chat/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/responses, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/responses/{response_id}, Methods: GET
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/responses/{response_id}/cancel, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/completions, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/messages, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/messages/count_tokens, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /inference/v1/generate, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /scale_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /is_scaling_elastic_ep, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/chat/completions/render, Methods: POST
(APIServer pid=1) INFO 03-14 12:22:53 [launcher.py:45] Route: /v1/completions/render, Methods: POST
(APIServer pid=1) INFO:     Started server process [1]
(APIServer pid=1) INFO:     Waiting for application startup.
(APIServer pid=1) INFO:     Application startup complete.
(APIServer pid=1) INFO:     172.18.0.4:44168 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 433, in _tokenize_singleton_prompt_async
(APIServer pid=1)     return params.apply_post_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 433, in apply_post_tokenization
(APIServer pid=1)     prompt["prompt_token_ids"] = self._validate_tokens(  # type: ignore[typeddict-unknown-key]
(APIServer pid=1)                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 417, in _validate_tokens
(APIServer pid=1)     tokens = validator(tokenizer, tokens)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 396, in _token_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 8192 tokens. However, you requested 4096 output tokens and your prompt contains at least 4097 input tokens, for a total of at least 8193 tokens. Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_tokens, value=4097)
(APIServer pid=1) INFO:     172.18.0.4:56702 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 433, in _tokenize_singleton_prompt_async
(APIServer pid=1)     return params.apply_post_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 433, in apply_post_tokenization
(APIServer pid=1)     prompt["prompt_token_ids"] = self._validate_tokens(  # type: ignore[typeddict-unknown-key]
(APIServer pid=1)                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 417, in _validate_tokens
(APIServer pid=1)     tokens = validator(tokenizer, tokens)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 396, in _token_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 8192 tokens. However, you requested 4096 output tokens and your prompt contains at least 4097 input tokens, for a total of at least 8193 tokens. Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_tokens, value=4097)
(APIServer pid=1) INFO:     172.18.0.4:56710 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 433, in _tokenize_singleton_prompt_async
(APIServer pid=1)     return params.apply_post_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 433, in apply_post_tokenization
(APIServer pid=1)     prompt["prompt_token_ids"] = self._validate_tokens(  # type: ignore[typeddict-unknown-key]
(APIServer pid=1)                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 417, in _validate_tokens
(APIServer pid=1)     tokens = validator(tokenizer, tokens)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 396, in _token_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 8192 tokens. However, you requested 4096 output tokens and your prompt contains at least 4097 input tokens, for a total of at least 8193 tokens. Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_tokens, value=4097)
(APIServer pid=1) INFO:     172.18.0.4:36988 - "POST /v1/chat/completions HTTP/1.1" 400 Bad Request
(APIServer pid=1) ERROR:    Exception in ASGI application
(APIServer pid=1) Traceback (most recent call last):
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/protocols/http/httptools_impl.py", line 416, in run_asgi
(APIServer pid=1)     result = await app(  # type: ignore[func-returns-value]
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
(APIServer pid=1)     return await self.app(scope, receive, send)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/applications.py", line 1160, in __call__
(APIServer pid=1)     await super().__call__(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/applications.py", line 107, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 186, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/errors.py", line 164, in __call__
(APIServer pid=1)     await self.app(scope, receive, _send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/cors.py", line 87, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 177, in __call__
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/prometheus_fastapi_instrumentator/middleware.py", line 175, in __call__
(APIServer pid=1)     await self.app(scope, receive, send_wrapper)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/middleware/exceptions.py", line 63, in __call__
(APIServer pid=1)     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 716, in __call__
(APIServer pid=1)     await self.middleware_stack(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 736, in app
(APIServer pid=1)     await route.handle(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/routing.py", line 290, in handle
(APIServer pid=1)     await self.app(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 130, in app
(APIServer pid=1)     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 53, in wrapped_app
(APIServer pid=1)     raise exc
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/starlette/_exception_handler.py", line 42, in wrapped_app
(APIServer pid=1)     await app(scope, receive, sender)
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 116, in app
(APIServer pid=1)     response = await f(request)
(APIServer pid=1)                ^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 670, in app
(APIServer pid=1)     raw_response = await run_endpoint_function(
(APIServer pid=1)                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/fastapi/routing.py", line 324, in run_endpoint_function
(APIServer pid=1)     return await dependant.call(**values)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 95, in wrapper
(APIServer pid=1)     return handler_task.result()
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/utils.py", line 116, in wrapper
(APIServer pid=1)     return await func(*args, **kwargs)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/api_router.py", line 55, in create_chat_completion
(APIServer pid=1)     generator = await handler.create_chat_completion(request, raw_request)
(APIServer pid=1)                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 305, in create_chat_completion
(APIServer pid=1)     result = await self.render_chat_request(request)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/chat_completion/serving.py", line 261, in render_chat_request
(APIServer pid=1)     conversation, engine_prompts = await self._preprocess_chat(
(APIServer pid=1)                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/entrypoints/openai/engine/serving.py", line 899, in _preprocess_chat
(APIServer pid=1)     (conversation,), (engine_prompt,) = await renderer.render_chat_async(
(APIServer pid=1)                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 818, in render_chat_async
(APIServer pid=1)     tok_prompts = await self.tokenize_prompts_async(dict_prompts, tok_params)
(APIServer pid=1)                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 507, in tokenize_prompts_async
(APIServer pid=1)     return await asyncio.gather(
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 500, in tokenize_prompt_async
(APIServer pid=1)     return await self._tokenize_singleton_prompt_async(prompt, params)
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/base.py", line 433, in _tokenize_singleton_prompt_async
(APIServer pid=1)     return params.apply_post_tokenization(self.tokenizer, prompt)  # type: ignore[arg-type]
(APIServer pid=1)            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 433, in apply_post_tokenization
(APIServer pid=1)     prompt["prompt_token_ids"] = self._validate_tokens(  # type: ignore[typeddict-unknown-key]
(APIServer pid=1)                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 417, in _validate_tokens
(APIServer pid=1)     tokens = validator(tokenizer, tokens)
(APIServer pid=1)              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=1)   File "/usr/local/lib/python3.12/dist-packages/vllm/renderers/params.py", line 396, in _token_len_check
(APIServer pid=1)     raise VLLMValidationError(
(APIServer pid=1) vllm.exceptions.VLLMValidationError: This model's maximum context length is 8192 tokens. However, you requested 4096 output tokens and your prompt contains at least 4097 input tokens, for a total of at least 8193 tokens. Please reduce the length of the input prompt or the number of requested output tokens. (parameter=input_tokens, value=4097)
^Cubuntu@l40s-90-us-west-or-1:~$ ^C
ubuntu@l40s-90-us-west-or-1:~$ cd ..
ubuntu@l40s-90-us-west-or-1
