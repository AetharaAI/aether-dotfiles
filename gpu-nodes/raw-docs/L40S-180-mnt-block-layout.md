poly@l40s-180-us-west-or-1:~$ cd /mnt/aetherpro
poly@l40s-180-us-west-or-1:/mnt/aetherpro$ ls -lah
total 28K
drwxr-xr-x  7 root   root   4.0K Feb  5 08:39 .
drwxr-xr-x  7 root   root   4.0K Feb  5 09:59 ..
drwxr-xr-x  3 ubuntu ubuntu 4.0K Feb  5 06:45 cache
drwxr-xr-x 13 ubuntu ubuntu 4.0K Mar  1 05:48 hf
drwxr-xr-x  2 root   root   4.0K Feb  5 08:39 hf-cache
drwxr-xr-x  3 root   root   4.0K Feb  5 06:35 models
drwxr-xr-x  2 ubuntu ubuntu 4.0K Feb  5 06:45 torch
poly@l40s-180-us-west-or-1:/mnt/aetherpro$ cd models
poly@l40s-180-us-west-or-1:/mnt/aetherpro/models$ ls
vision
poly@l40s-180-us-west-or-1:/mnt/aetherpro/models$ cd vision
poly@l40s-180-us-west-or-1:/mnt/aetherpro/models/vision$ ls
Qwen3-VL-30B-Thinking
poly@l40s-180-us-west-or-1:/mnt/aetherpro/models/vision$ cdm
Command 'cdm' not found, but there are 19 similar ones.
poly@l40s-180-us-west-or-1:/mnt/aetherpro/models/vision$ cdn
Command 'cdn' not found, did you mean:
  command 'idn' from deb idn (1.41-1)
  command 'cdi' from deb cdo (2.3.0-1)
  command 'cdw' from deb cdw (0.8.1-3)
  command 'cdp' from deb irpas (0.10-9)
  command 'rcdn' from deb rcm (1.3.4-1)
  command 'cdb' from deb tinycdb (0.81-1)
  command 'cdo' from deb cdo (2.3.0-1)
  command 'cd5' from deb cd5 (0.1-4)
  command 'cde' from deb cde (0.1+git9-g551e54d-1.2)
Try: apt install <deb name>
poly@l40s-180-us-west-or-1:/mnt/aetherpro/models/vision$ cd
poly@l40s-180-us-west-or-1:~$ cd aetherpro-extra1
-bash: cd: aetherpro-extra1: No such file or directory
poly@l40s-180-us-west-or-1:~$ df -h
Filesystem      Size  Used Avail Use% Mounted on
tmpfs            18G  1.6M   18G   1% /run
/dev/sda1       387G  169G  219G  44% /
tmpfs            87G     0   87G   0% /dev/shm
tmpfs           5.0M     0  5.0M   0% /run/lock
/dev/sda16      881M  117M  703M  15% /boot
/dev/sda15      105M  6.2M   99M   6% /boot/efi
/dev/sdb4       624G  561G   31G  95% /mnt/aetherpro-extra2
/dev/sdb1       918G  240G  632G  28% /mnt/aetherpro-extra1
tmpfs            18G   16K   18G   1% /run/user/1003
poly@l40s-180-us-west-or-1:~$ cd /mnt/aetherpro-extra1
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra1$ ls -la
total 36
drwxr-xr-x 6 ubuntu ubuntu  4096 Mar  1 05:57 .
drwxr-xr-x 7 root   root    4096 Feb  5 09:59 ..
drwxrwxr-x 4 ubuntu ubuntu  4096 Mar  1 05:59 hf-cache
drwxrwxr-x 6 ubuntu ubuntu  4096 Feb  5 11:22 llms
drwx------ 2 ubuntu ubuntu 16384 Feb  5 11:15 lost+found
drwxrwsr-x 3 ubuntu ubuntu  4096 Mar  1 05:57 models
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra1$ cd models
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra1/models$ ls -la
total 12
drwxrwsr-x 3 ubuntu ubuntu 4096 Mar  1 05:57 .
drwxr-xr-x 6 ubuntu ubuntu 4096 Mar  1 05:57 ..
drwxrwsr-x 3 ubuntu ubuntu 4096 Mar  1 08:38 vision
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra1/models$ cd vision
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra1/models/vision$ ls
Qwen3.5-122B-A10B-AWQ-4bit
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra1/models/vision$ cd /mnt/aetherpro-extra2
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2$ ls -la
total 40
drwxr-xr-x 7 ubuntu ubuntu  4096 Feb  4 03:24 .
drwxr-xr-x 7 root   root    4096 Feb  5 09:59 ..
drwxrwxr-x 3 ubuntu ubuntu  4096 Jan 31 05:11 hf
drwx------ 2 ubuntu ubuntu 16384 Jan 29 23:59 lost+found
drwxr-xr-x 3 ubuntu ubuntu  4096 Feb  2 22:37 models
drwxrwxr-x 4 ubuntu ubuntu  4096 Feb  4 03:25 pip_cache
drwxrwxr-x 4 ubuntu ubuntu  4096 Feb  4 03:22 uv_cache
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2$ cd models
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2/models$ ls -lah
total 12K
drwxr-xr-x 3 ubuntu ubuntu 4.0K Feb  2 22:37 .
drwxr-xr-x 7 ubuntu ubuntu 4.0K Feb  4 03:24 ..
drwxr-xr-x 3 ubuntu ubuntu 4.0K Feb  3 10:02 llm
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2/models$ cd llm
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2/models/llm$ ls -lah
total 12K
drwxr-xr-x 3 ubuntu ubuntu 4.0K Feb  3 10:02 .
drwxr-xr-x 3 ubuntu ubuntu 4.0K Feb  2 22:37 ..
drwxr-xr-x 5 ubuntu ubuntu 4.0K Feb  3 10:02 Kimi-K2.5
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2/models/llm$ cd Kimi-K2.5
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2/models/llm/Kimi-K2.5$ ls -lah
total 555G
drwxr-xr-x 5 ubuntu ubuntu 4.0K Feb  3 10:02 .
drwxr-xr-x 3 ubuntu ubuntu 4.0K Feb  3 10:02 ..
drwxrwxr-x 3 ubuntu ubuntu 4.0K Feb  2 22:38 .cache
-rw-rw-r-- 1 ubuntu ubuntu 1.7K Feb  2 22:38 .gitattributes
-rw-rw-r-- 1 ubuntu ubuntu 1.5K Feb  2 22:38 LICENSE
-rw-rw-r-- 1 ubuntu ubuntu  34K Feb  2 22:38 README.md
-rw-rw-r-- 1 ubuntu ubuntu 1.7K Feb  2 22:38 THIRD_PARTY_NOTICES.md
-rw-rw-r-- 1 ubuntu ubuntu 3.7K Feb  2 22:38 chat_template.jinja
-rw-rw-r-- 1 ubuntu ubuntu 5.3K Feb  2 22:38 config.json
-rw-rw-r-- 1 ubuntu ubuntu  11K Feb  2 22:38 configuration_deepseek.py
-rw-rw-r-- 1 ubuntu ubuntu 5.4K Feb  2 22:38 configuration_kimi_k25.py
drwxrwxr-x 2 ubuntu ubuntu 4.0K Feb  2 22:38 docs
drwxrwxr-x 2 ubuntu ubuntu 4.0K Feb  2 22:38 figures
-rw-rw-r-- 1 ubuntu ubuntu   52 Feb  2 22:38 generation_config.json
-rw-rw-r-- 1 ubuntu ubuntu 6.8K Feb  2 22:38 kimi_k25_processor.py
-rw-rw-r-- 1 ubuntu ubuntu 9.8K Feb  2 22:38 kimi_k25_vision_processing.py
-rw-rw-r-- 1 ubuntu ubuntu  13K Feb  2 22:38 media_utils.py
-rw-rw-r-- 1 ubuntu ubuntu 949M Feb  2 22:38 model-00001-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:12 model-00002-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:33 model-00003-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 02:53 model-00004-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:08 model-00005-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:39 model-00006-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:48 model-00007-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:04 model-00008-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:13 model-00009-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:33 model-00010-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:34 model-00011-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:34 model-00012-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:34 model-00013-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:07 model-00014-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:50 model-00015-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:50 model-00016-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:50 model-00017-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 01:50 model-00018-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 05:21 model-00019-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 02:53 model-00020-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 02:53 model-00021-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 02:54 model-00022-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 02:54 model-00023-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 05:16 model-00024-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:40 model-00025-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:10 model-00026-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:10 model-00027-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:10 model-00028-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:10 model-00029-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:11 model-00030-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 08:06 model-00031-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:32 model-00032-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 08:06 model-00033-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:38 model-00034-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:37 model-00035-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:38 model-00036-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:38 model-00037-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:37 model-00038-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 03:38 model-00039-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 08:01 model-00040-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 08:09 model-00041-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 05:36 model-00042-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 05:36 model-00043-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:07 model-00044-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:07 model-00045-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:08 model-00046-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:08 model-00047-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 09:38 model-00048-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:32 model-00049-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:32 model-00050-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:32 model-00051-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:33 model-00052-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 10:02 model-00053-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 10:01 model-00054-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:47 model-00055-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:48 model-00056-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:48 model-00057-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:49 model-00058-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:49 model-00059-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:49 model-00060-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 9.2G Feb  3 07:50 model-00061-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 4.4G Feb  3 07:50 model-00062-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 104M Feb  3 07:50 model-00063-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu 796M Feb  3 07:50 model-00064-of-000064.safetensors
-rw-rw-r-- 1 ubuntu ubuntu  23M Feb  3 07:50 model.safetensors.index.json
-rw-rw-r-- 1 ubuntu ubuntu  77K Feb  3 07:50 modeling_deepseek.py
-rw-rw-r-- 1 ubuntu ubuntu  50K Feb  3 07:50 modeling_kimi_k25.py
-rw-rw-r-- 1 ubuntu ubuntu  742 Feb  3 07:50 preprocessor_config.json
-rw-rw-r-- 1 ubuntu ubuntu 2.7M Feb  3 07:50 tiktoken.model
-rw-rw-r-- 1 ubuntu ubuntu  14K Feb  3 07:50 tokenization_kimi.py
-rw-rw-r-- 1 ubuntu ubuntu 4.8K Feb  3 07:50 tokenizer_config.json
-rw-rw-r-- 1 ubuntu ubuntu  17K Feb  3 07:50 tool_declaration_ts.py
poly@l40s-180-us-west-or-1:/mnt/aetherpro-extra2/models/llm/Kimi-K2.5$
