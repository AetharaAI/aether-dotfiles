poly@l4-360-us-west-or-1:~$ 
poly@l4-360-us-west-or-1:~$ cd /mnt/aetherpro
poly@l4-360-us-west-or-1:/mnt/aetherpro$ ls
cache  containers  hf-cache  lost+found  models
poly@l4-360-us-west-or-1:/mnt/aetherpro$ cd models
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ ls
audio  diffusion   llm       redwatchcyankiw  vision
cache  embeddings  redwatch  rerankers        voice
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd audio
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ ls -la
total 52
drwxrwxr-x 13 ubuntu docker 4096 Mar  9 02:52 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
drwxrwxr-x  4 ubuntu docker 4096 Mar  6 10:04 .locks
drwxrwxr-x  8 ubuntu docker 4096 Mar  9 07:40 OpenMOSS-Team
drwxrwxr-x  3 ubuntu docker 4096 Mar  7 03:07 Qwen
drwxrwxr-x  3 ubuntu docker 4096 Mar  3 06:53 Systran
drwxrwxr-x  6 ubuntu docker 4096 Feb 17 23:34 kokoro
drwxrwxr-x  3 ubuntu docker 4096 Feb 28 10:05 mistralai
drwxrwxr-x  5 ubuntu docker 4096 Mar  6 10:04 models--Systran--faster-whisper-base
drwxrwxr-x  5 ubuntu docker 4096 Mar  3 07:13 models--Systran--faster-whisper-large-v3
drwxrwxr-x  3 ubuntu docker 4096 Feb 28 06:56 nvidia
drwxrwxr-x  6 ubuntu docker 4096 Feb 18 02:49 personaplex
drwxrwxr-x  5 ubuntu docker 4096 Mar  2 16:01 whisper
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd embeddings
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/embeddings$ ls -la
total 12
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 17 12:49 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
drwxrwxr-x  6 ubuntu ubuntu 4096 Feb 17 12:49 bge-m3
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/embeddings$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd rerankers
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/rerankers$ ls -la
total 12
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 17 12:51 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
drwxrwxr-x  4 ubuntu ubuntu 4096 Feb 17 12:51 bge-reranker-v2-m3
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/rerankers$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd llm
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/llm$ ls -la
total 20
drwxrwxr-x  5 ubuntu ubuntu 4096 Feb 27 11:09 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 22 11:54 Nanbeige
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 28 03:32 cyankiwi
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 23 01:46 prithivMLmods
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/llm$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd voice
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/voice$ ls -la
total 8
drwxrwxr-x  2 ubuntu ubuntu 4096 Feb 17 09:50 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/voice$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd vision
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/vision$ ls -la
total 12
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 27 11:33 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 27 14:02 cyankiwi
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/vision$ cd cyankiwi
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/vision/cyankiwi$ ls -la
total 12
drwxrwxr-x 3 ubuntu ubuntu 4096 Feb 27 14:02 .
drwxrwxr-x 3 ubuntu ubuntu 4096 Feb 27 11:33 ..
drwxrwxr-x 3 ubuntu ubuntu 4096 Feb 27 14:02 Qwen3.5-35B-A3B-AWQ-4bit
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/vision/cyankiwi$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/vision$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd redwatchcyankiw 
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/redwatchcyankiw$ ls -la
total 12
drwxrwxr-x  3 ubuntu ubuntu 4096 Feb 28 11:55 .
drwxrwxr-x 12 ubuntu ubuntu 4096 Feb 28 11:55 ..
drwxrwxr-x  2 ubuntu ubuntu 4096 Feb 28 11:55 VulnLLM-R-7B-AWQ-8bit
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/redwatchcyankiw$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd llm
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/llm$ cd cyankiwi
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/llm/cyankiwi$ ls -la
total 12
drwxrwxr-x 3 ubuntu ubuntu 4096 Feb 28 03:32 .
drwxrwxr-x 5 ubuntu ubuntu 4096 Feb 27 11:09 ..
drwxrwxr-x 3 ubuntu ubuntu 4096 Feb 28 03:32 MiniMax-M2.5-REAP-139B-A10B-AWQ-4bit
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/llm/cyankiwi$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/llm$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models$ cd audio
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ cd OpenMOSS-Team
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/OpenMOSS-Team$ ls -la
total 32
drwxrwxr-x  8 ubuntu docker 4096 Mar  9 07:40 .
drwxrwxr-x 13 ubuntu docker 4096 Mar  9 02:52 ..
drwxrwxr-x  4 ubuntu docker 4096 Mar  8 10:51 MOSS-Audio-Tokenizer
drwxrwxr-x  3 ubuntu ubuntu 4096 Mar  9 07:40 MOSS-SoundEffect
drwxrwxr-x  3 ubuntu ubuntu 4096 Mar  9 18:54 MOSS-TTS
drwxrwxr-x  3 ubuntu docker 4096 Mar  7 05:40 MOSS-TTS-Realtime
drwxrwxr-x  3 ubuntu docker 4096 Mar  8 14:50 MOSS-TTSD-v1.0
drwxrwxr-x  3 ubuntu docker 4096 Mar  8 12:25 MOSS-VoiceGenerator
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/OpenMOSS-Team$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ cd mistralaimistralai
-bash: cd: mistralaimistralai: No such file or directory
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ cd mistralai
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/mistralai$ ls -la
total 12
drwxrwxr-x  3 ubuntu docker 4096 Feb 28 10:05 .
drwxrwxr-x 13 ubuntu docker 4096 Mar  9 02:52 ..
drwxrwxr-x  3 ubuntu docker 4096 Feb 28 10:05 Voxtral-Mini-4B-Realtime-2602
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/mistralai$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ cd Qwen
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/Qwen$ ls -la
total 12
drwxrwxr-x  3 ubuntu docker 4096 Mar  7 03:07 .
drwxrwxr-x 13 ubuntu docker 4096 Mar  9 02:52 ..
drwxrwxr-x  3 ubuntu docker 4096 Mar  7 03:07 Qwen3-ASR-1.7B
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/Qwen$ cd ..
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio$ cd nvidia
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/nvidia$ ls -la
total 12
drwxrwxr-x  3 ubuntu docker 4096 Feb 28 06:56 .
drwxrwxr-x 13 ubuntu docker 4096 Mar  9 02:52 ..
drwxrwxr-x  4 ubuntu docker 4096 Feb 28 06:56 music-flamingo-2601-hf
poly@l4-360-us-west-or-1:/mnt/aetherpro/models/audio/nvidia$ 
