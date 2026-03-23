➜  ~ ip route
default via 192.168.4.1 dev eno1 proto dhcp metric 100
default via 192.168.4.1 dev wlp4s0 proto dhcp metric 600
169.254.0.0/16 dev eno1 scope link metric 1000
172.17.0.0/16 dev docker0 proto kernel scope link src 172.17.0.1 linkdown
172.18.0.0/16 dev br-7a931e4c06e9 proto kernel scope link src 172.18.0.1 linkdown
172.19.0.0/16 dev br-27f6323121a4 proto kernel scope link src 172.19.0.1
172.20.0.0/16 dev br-82145f6fa750 proto kernel scope link src 172.20.0.1 linkdown
172.21.0.0/16 dev br-4cec80a6696d proto kernel scope link src 172.21.0.1 linkdown
172.22.0.0/16 dev br-480397be17dd proto kernel scope link src 172.22.0.1
172.23.0.0/16 dev br-978fc03c515c proto kernel scope link src 172.23.0.1 linkdown
192.168.4.0/22 dev eno1 proto kernel scope link src 192.168.4.27 metric 100
192.168.4.0/22 dev wlp4s0 proto kernel scope link src 192.168.4.60 metric 600
➜  ~ nmcli connection show --active
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
lines 1-11/11 (END)
hf download cyankiwi/MiniMax-M2.5-REAP-139B-A10B-AWQ-4bit  --local-dir cyankiwi/MiniMax-M2.5-REAP-139B-A10B-AWQ-4bit


curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a precise assistant.\"},
      {\"role\": \"user\", \"content\": \"Reply with the model name you are serving and one sentence about your specialty.\"}
    ],
    \"temperature\": 0.2,
    \"max_tokens\": 120
  }" | jq -r '.choices[0].message.content'


curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a careful coding assistant.\"},
      {\"role\": \"user\", \"content\": \"Write a Python function that validates an IPv4 address and include 3 test cases.\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 300
  }" | jq -r '.choices[0].message.content'





curl -s "$API_BASE/models" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  | jq -r



HF_TOKEN=REDACTED_HF_TOKEN

curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"omnicoder\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a senior engineer. Be exact.\"},
      {\"role\": \"user\", \"content\": \"Find the bug, explain it briefly, and fix this code:\\n\\ndef is_even(n):\\n    return n % 2 == 1\\n\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 300
  }" | jq -r '.choices[0].message.content'




curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a senior engineer. Be exact.\"},
      {\"role\": \"user\", \"content\": \"Find the bug, explain it briefly, and fix this code:\n\ndef is_even(n):\n    return n % 2 == 1\n\"}
    ],
    \"temperature\": 0.1,
    \"max_tokens\": 300
  }" | jq .




curl -fsSL https://asr.aetherpro.us/openapi.json -o voiceops-openapi.json && jq '.info, (.paths | keys)' asr-openapi.json


curl -s "$API_BASE/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"$MODEL_NAME\",
    \"messages\": [
      {\"role\": \"system\", \"content\": \"You are a precise assistant.\"},
      {\"role\": \"user\", \"content\": \"Reply with the model name you are serving and one sentence about your specialty.\"}
    ],
    \"temperature\": 0.2,
    \"max_tokens\": 120
  }" | jq -r '.choices[0].message.content'


export A3_API_BASE="https://api.aetherpro.tech/v1"
export A3_API_KEY="REDACTED_AETHER_MASTER_KEY"
export MODEL_A3="omnicoder"


export A3_API_BASE="https://api.blackboxaudio.tech/v1"
export A3_API_KEY="REDACTED_AETHER_API_KEY"

export MODEL_A3="openai/qwen3.5-122"
export MODEL_AX="omnicoder"
export MODEL_AX="minicpm-v"



export MODEL_C="qwen3.5-9b"

export A3_API_BASE="https://api.aetherpro.tech/v1"
export A3_API_KEY="REDACTED_AETHER_MASTER_KEY"
export MODEL_122="qwen3.5-122"





NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)
























NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)...skipping...
NAME                UUID                                  TYPE      DEVICE     >
Wired connection 1  71f1e3db-072f-3cae-b3ce-91ff1b2b452f  ethernet  eno1       >
fastify             eceeee65-d97d-41fb-a167-344b8bd4adcb  wifi      wlp4s0     >
tailscale0          f46d788f-e852-4c8a-8754-d29000708529  tun       tailscale0 >
br-27f6323121a4     91b13f9c-32f1-4da6-8c43-519f688e5103  bridge    br-27f63231>
br-480397be17dd     528ea01f-c8a0-4027-8708-e141683bf71c  bridge    br-480397be>
br-4cec80a6696d     e9032e28-513a-4484-85d2-eba7e4248c3d  bridge    br-4cec80a6>
br-7a931e4c06e9     c9e13cd2-b8ec-4fae-90d8-0ba6c9377c73  bridge    br-7a931e4c>
br-82145f6fa750     0dd32b13-b5a5-45a2-b6df-823557b0f676  bridge    br-82145f6f>
br-978fc03c515c     785c7df9-9ac8-443f-8425-e3b41b1d5831  bridge    br-978fc03c>
docker0             50b86f2d-9a3c-4a1a-aea6-c75e6b81c3a2  bridge    docker0    >
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
lines 1-11/11 (END)
