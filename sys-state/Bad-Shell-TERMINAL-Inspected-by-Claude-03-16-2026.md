➜  ~ cd Aether-Voice-Platform
➜  Aether-Voice-Platform ls
Aether-Voice-Build-brainstorming-Notes.md
Aether-Voice-M
Aether-Voice-Platform-Patent-Grade-Spec-Build-Prompt.md
Aether-Voice-X
Domain-Specific-LLM-Knowledge-Convo.md
Electrical--Docs
GPT-breaking-down-logo-design.md
Motivational-Quotes-ssh-tunnel-command.md
voice-ops-openapi.json
voice-studio-openapi.json
➜  Aether-Voice-Platform cd Aether-Voice-X
➜  Aether-Voice-X git:(main) ✗ curl -fsSL https://voice.aetherpro.us/openapi.json -o voiceops-openapi.json && jq '.info, .paths | keys[0:10]' voiceops-openapi.json
[
  "title",
  "version"
]
[
  "/api/v1/agents",
  "/api/v1/agents/{agent_id}/config",
  "/api/v1/analytics/summary",
  "/api/v1/auth/bootstrap",
  "/api/v1/auth/login",
  "/api/v1/auth/me",
  "/api/v1/business-hours",
  "/api/v1/calls",
  "/api/v1/calls/outbound",
  "/api/v1/calls/{call_id}"
]
➜  Aether-Voice-X git:(main) ✗ ls -la
total 884
drwxrwxr-x 26 cory cory   4096 Mar 16 13:20 .
drwxrwxr-x  5 cory cory   4096 Mar 11 03:59 ..
-rw-rw-r--  1 cory cory   5383 Mar  9 00:25 AETHERPRO_INFRA_TOPOLOGY.md
-rw-rw-r--  1 cory cory  17460 Mar 10 05:54 AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md
-rw-rw-r--  1 cory cory  17550 Mar  6 06:34 Aether-Voice-Build-brainstorming-Notes.md
-rw-rw-r--  1 cory cory  30619 Mar  6 06:34 Aether-Voice-Platform-Patent-Grade-Spec-Build-Prompt.md
drwxrwxr-x  2 cory cory   4096 Mar 12 03:17 articles
-rw-rw-r--  1 cory cory   9095 Mar  7 23:58 ASR-Realtime-1st-UI-Clean-Response-03-07-2026.md
-rw-rw-r--  1 cory cory   3761 Mar  9 07:05 ASR-TTS-realtime-text.md
drwxrwxr-x  2 cory cory   4096 Mar 11 15:25 audio-tts
-rw-rw-r--  1 cory cory   4831 Mar 14 01:32 CHANGELOG.md
-rw-rw-r--  1 cory cory  24073 Mar  8 05:05 Codex-Loop-Moss-Realtime-integration.md
-rw-rw-r--  1 cory cory   5240 Mar 12 04:47 codex-prompt-fix-helium-voice.md
-rw-rw-r--  1 cory cory   5823 Mar 11 06:36 CONTEXT_HANDOFF-03-11-2026.md
-rw-rw-r--  1 cory cory   4312 Mar  9 20:12 current-nginx.conf
-rw-rw-r--  1 cory cory    582 Mar  6 22:52 docker-compose.dev.yml
-rw-rw-r--  1 cory cory  19003 Mar 14 00:39 docker-compose.yml
drwxrwxr-x  2 cory cory   4096 Mar 14 00:11 docs
drwxrwxr-x  3 cory cory   4096 Mar  9 13:41 DOSSIER
-rw-rw-r--  1 cory cory   7376 Mar  7 06:05 Enhancement-List-GPT-5.4-After-1st-asr-success.md
-rw-rw-r--  1 cory cory   2728 Mar  7 22:22 .env
-rw-rw-r--  1 cory cory   9011 Mar 14 00:39 .env.example
-rw-rw-r--  1 cory cory  11937 Mar  8 05:07 Founder-Project-Register.md
drwxrwxr-x  8 cory cory   4096 Mar 14 11:54 .git
-rw-rw-r--  1 cory cory    104 Mar  6 23:10 .gitignore
drwxrwxr-x  2 cory cory   4096 Mar  9 17:49 go-to-market
drwxrwxr-x  2 cory cory   4096 Mar 12 08:07 images
drwxrwxr-x  8 cory cory   4096 Mar  6 07:00 infra
drwxrwxr-x  2 cory cory   4096 Mar 14 01:32 kokoro-files
drwxrwxr-x  2 cory cory   4096 Mar  6 23:44 legacy-asr
-rw-rw-r--  1 cory cory   1061 Mar  6 07:05 LICENSE
drwxrwxr-x  2 cory cory   4096 Mar 11 06:53 logos
-rw-rw-r--  1 cory cory    314 Mar  6 07:05 Makefile
drwxrwxr-x  2 cory cory   4096 Mar  8 00:15 modelcards
drwxrwxr-x  4 cory cory   4096 Mar  9 08:58 model-runners
-rw-rw-r--  1 cory cory   7813 Mar  9 10:39 OpenMOSS-Family-Wiring-State-2026-03-09.md
drwxrwxr-x  2 cory cory   4096 Mar  9 00:16 OpenMoss-Info
-rw-rw-r--  1 cory cory   5968 Mar  9 00:25 OpenMOSS-Realtime-State-Snapshot-2026-03-08.md
-rw-rw-r--  1 cory cory    989 Mar 11 07:41 Platfor-Execution-Lanes.md
-rw-rw-r--  1 cory cory  10413 Mar 12 07:54 POLYMORPH_REALTIME_ASR_BACKEND_INTEGRATION.md
-rw-rw-r--  1 cory cory   4621 Mar 11 06:38 POLYMORPH_VOICE_INTEGRATION_NOTE-03-11-2026.md
-rw-rw-r--  1 cory cory   3080 Mar 11 06:37 PRODUCT_MANIFEST.md
-rw-rw-r--  1 cory cory  12435 Mar 14 12:38 PROJECT_STATE.md
-rw-rw-r--  1 cory cory   1758 Mar 11 06:05 project-state-note-03-11-2026.md
drwxrwxr-x  3 cory cory   4096 Mar  7 06:30 .pytest_cache
-rw-rw-r--  1 cory cory     55 Mar  6 07:24 pytest.ini
-rw-rw-r--  1 cory cory   5947 Mar 14 00:39 README.md
-rw-rw-r--  1 cory cory   3395 Mar 14 01:32 REALTIME_STACK_SNAPSHOT_2026-03-14.md
-rw-rw-r--  1 cory cory   1123 Mar 12 07:06 reboot_ready_check.sh
-rw-rw-r--  1 cory cory   1102 Mar 12 07:06 save_box_state.sh
-rw-rw-r--  1 cory cory    605 Mar 12 07:05 save_compose_state.sh
-rw-rw-r--  1 cory cory  17105 Mar 12 09:54 SBIR_INFRASTRUCTURE_AND_CAPABILITY_SUMMARY_2026-03-12.md
drwxrwxr-x  2 cory cory   4096 Mar 11 01:37 screenshots
drwxrwxr-x  3 cory cory   4096 Mar 11 00:05 scripts
drwxrwxr-x  4 cory cory   4096 Mar  6 07:00 sdk
drwxrwxr-x 10 cory cory   4096 Mar 14 00:39 services
drwxrwxr-x  7 cory cory   4096 Mar  6 07:00 tests
-rw-rw-r--  1 cory cory  10909 Mar 10 00:21 tts.aetherpro.us
drwxrwxr-x  2 cory cory   4096 Mar 11 01:37 voice-agents
-rw-rw-r--  1 cory cory  26519 Mar 16 13:20 voiceops-openapi.json
-rw-rw-r--  1 cory cory  11162 Mar 14 12:38 VOICEOPS_REALTIME_VOICE_API_CONTRACT_2026-03-14.md
drwxrwxr-x  2 cory cory   4096 Mar 11 01:37 voice-profiles
drwxrwxr-x  2 cory cory   4096 Mar  9 15:39 voice-studio
-rw-rw-r--  1 cory cory 195850 Mar 13 19:10 vox-docker-logs-image-history.md
-rw-rw-r--  1 cory cory 203398 Mar  7 23:59 Voxstral-Runtime-logs-1st-Clean-Streaming-Generation.md
drwxrwxr-x  2 cory cory   4096 Mar  9 12:54 zsh
➜  Aether-Voice-X git:(main) ✗ ls
AETHERPRO_INFRA_TOPOLOGY.md                               OpenMoss-Info
AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md  OpenMOSS-Realtime-State-Snapshot-2026-03-08.md
Aether-Voice-Build-brainstorming-Notes.md                 Platfor-Execution-Lanes.md
Aether-Voice-Platform-Patent-Grade-Spec-Build-Prompt.md   POLYMORPH_REALTIME_ASR_BACKEND_INTEGRATION.md
articles                                                  POLYMORPH_VOICE_INTEGRATION_NOTE-03-11-2026.md
ASR-Realtime-1st-UI-Clean-Response-03-07-2026.md          PRODUCT_MANIFEST.md
ASR-TTS-realtime-text.md                                  PROJECT_STATE.md
audio-tts                                                 project-state-note-03-11-2026.md
CHANGELOG.md                                              pytest.ini
Codex-Loop-Moss-Realtime-integration.md                   README.md
codex-prompt-fix-helium-voice.md                          REALTIME_STACK_SNAPSHOT_2026-03-14.md
CONTEXT_HANDOFF-03-11-2026.md                             reboot_ready_check.sh
current-nginx.conf                                        save_box_state.sh
docker-compose.dev.yml                                    save_compose_state.sh
docker-compose.yml                                        SBIR_INFRASTRUCTURE_AND_CAPABILITY_SUMMARY_2026-03-12.md
docs                                                      screenshots
DOSSIER                                                   scripts
Enhancement-List-GPT-5.4-After-1st-asr-success.md         sdk
Founder-Project-Register.md                               services
go-to-market                                              tests
images                                                    tts.aetherpro.us
infra                                                     voice-agents
kokoro-files                                              voiceops-openapi.json
legacy-asr                                                VOICEOPS_REALTIME_VOICE_API_CONTRACT_2026-03-14.md
LICENSE                                                   voice-profiles
logos                                                     voice-studio
Makefile                                                  vox-docker-logs-image-history.md
modelcards                                                Voxstral-Runtime-logs-1st-Clean-Streaming-Generation.md
model-runners                                             zsh
OpenMOSS-Family-Wiring-State-2026-03-09.md
➜  Aether-Voice-X git:(main) ✗ curl -fsSL https://asr.aetherpro.us/openapi.json -o asr-openapi.json && jq '.info, (.paths | keys)' asr-openapi.json
{
  "title": "Aether Voice Gateway",
  "version": "1.0.0"
}
[
  "/v1/asr/analyze",
  "/v1/asr/stream/start",
  "/v1/asr/transcribe",
  "/v1/asr/triage",
  "/v1/health",
  "/v1/metrics",
  "/v1/models",
  "/v1/sessions",
  "/v1/sessions/{session_id}",
  "/v1/sessions/{session_id}/end",
  "/v1/tts/artifacts/download",
  "/v1/tts/stream/start",
  "/v1/tts/studio/overview",
  "/v1/tts/studio/providers",
  "/v1/tts/studio/providers/{provider}/models",
  "/v1/tts/studio/routes/{route_name}/warmup",
  "/v1/tts/studio/routing",
  "/v1/tts/studio/voices",
  "/v1/tts/studio/voices/import",
  "/v1/tts/synthesize",
  "/v1/voice/turn"
]
➜  Aether-Voice-X git:(main) ✗ ls -lh --time-style=long-iso *.json
-rw-rw-r-- 1 cory cory 29K 2026-03-16 13:26 asr-openapi-03-16-2026.json
-rw-rw-r-- 1 cory cory 26K 2026-03-16 13:20 voiceops-openapi-03-16-2026.json
➜  Aether-Voice-X git:(main) ✗ ls
AETHERPRO_INFRA_TOPOLOGY.md                               OpenMOSS-Family-Wiring-State-2026-03-09.md
AETHERPRO_VOICE_PLATFORM_TECHNICAL_HANDOFF_2026-03-09.md  OpenMoss-Info
Aether-Voice-Build-brainstorming-Notes.md                 OpenMOSS-Realtime-State-Snapshot-2026-03-08.md
Aether-Voice-Platform-Patent-Grade-Spec-Build-Prompt.md   Platfor-Execution-Lanes.md
articles                                                  POLYMORPH_REALTIME_ASR_BACKEND_INTEGRATION.md
asr-openapi-03-16-2026.json                               POLYMORPH_VOICE_INTEGRATION_NOTE-03-11-2026.md
ASR-Realtime-1st-UI-Clean-Response-03-07-2026.md          PRODUCT_MANIFEST.md
ASR-TTS-realtime-text.md                                  PROJECT_STATE.md
audio-tts                                                 project-state-note-03-11-2026.md
CHANGELOG.md                                              pytest.ini
Codex-Loop-Moss-Realtime-integration.md                   README.md
codex-prompt-fix-helium-voice.md                          REALTIME_STACK_SNAPSHOT_2026-03-14.md
CONTEXT_HANDOFF-03-11-2026.md                             reboot_ready_check.sh
current-nginx.conf                                        save_box_state.sh
docker-compose.dev.yml                                    save_compose_state.sh
docker-compose.yml                                        SBIR_INFRASTRUCTURE_AND_CAPABILITY_SUMMARY_2026-03-12.md
docs                                                      screenshots
DOSSIER                                                   scripts
Enhancement-List-GPT-5.4-After-1st-asr-success.md         sdk
Founder-Project-Register.md                               services
go-to-market                                              tests
images                                                    tts.aetherpro.us
infra                                                     voice-agents
kokoro-files                                              voiceops-openapi-03-16-2026.json
legacy-asr                                                VOICEOPS_REALTIME_VOICE_API_CONTRACT_2026-03-14.md
LICENSE                                                   voice-profiles
logos                                                     voice-studio
Makefile                                                  vox-docker-logs-image-history.md
modelcards                                                Voxstral-Runtime-logs-1st-Clean-Streaming-Generation.md
model-runners                                             zsh
➜  Aether-Voice-X git:(main) ✗ cd ..
➜  Aether-Voice-Platform ls -lh --time-style=long-iso *.json
-rw-rw-r-- 1 cory cory 29K 2026-03-16 13:26 asr-openapi-03-16-2026.json
-rw-rw-r-- 1 cory cory 26K 2026-03-16 13:20 voiceops-openapi-03-16-2026.json
-rw-rw-r-- 1 cory cory 53K 2026-03-09 07:23 voice-ops-openapi.json
-rw-rw-r-- 1 cory cory 50K 2026-03-09 07:20 voice-studio-openapi.json
➜  Aether-Voice-Platform stat -c '%n | modified: %y' *.json
asr-openapi-03-16-2026.json | modified: 2026-03-16 13:26:09.383737000 -0400
voiceops-openapi-03-16-2026.json | modified: 2026-03-16 13:20:09.355752000 -0400
voice-ops-openapi.json | modified: 2026-03-09 07:23:48.611395000 -0400
voice-studio-openapi.json | modified: 2026-03-09 07:20:59.233811000 -0400
➜  Aether-Voice-Platform stat -c '%n | modified: %y' voice-studio-openapi.json
voice-studio-openapi.json | modified: 2026-03-09 07:20:59.233811000 -0400
➜  Aether-Voice-Platform stat voice-studio-openapi.json
  File: voice-studio-openapi.json
  Size: 51104     	Blocks: 104        IO Block: 4096   regular file
Device: 10302h/66306d	Inode: 20082748    Links: 1
Access: (0664/-rw-rw-r--)  Uid: ( 1000/    cory)   Gid: ( 1000/    cory)
Access: 2026-03-16 13:27:04.630198532 -0400
Modify: 2026-03-09 07:20:59.233811000 -0400
Change: 2026-03-09 07:25:15.025195197 -0400
 Birth: 2026-03-09 07:25:15.025195197 -0400
➜  Aether-Voice-Platform curl -fsSL https://voice.aetherpro.us/openapi.json -o "voice-ops-openapi-$(date +%F).json"
➜  Aether-Voice-Platform curl -fsSL https://studio.aetherpro.us/openapi.json -o "voice-studio-openapi-$(date +%F).json"
curl -fsSL https://asr.aetherpro.us/openapi.json -o "asr-openapi-$(date +%F).json"
curl: (60) SSL: no alternative certificate subject name matches target host name 'studio.aetherpro.us'
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the web page mentioned above.
➜  Aether-Voice-Platform curl -fsSL https://asr.aetherpro.us/openapi.json -o "voice-studio-openapi-$(date +%F).json"
curl -fsSL https://asr.aetherpro.us/openapi.json -o "asr-openapi-$(date +%F).json"
➜  Aether-Voice-Platform curl -fsSL -D "voice-ops-openapi-$(date +%F).headers" \
  https://voice.aetherpro.us/openapi.json \
  -o "voice-ops-openapi-$(date +%F).json"
➜  Aether-Voice-Platform curl -fsSL -D "voice-studio-openapi-$(date +%F).headers" \
  https://studio.aetherpro.us/openapi.json \
  -o "voice-studio-openapi-$(date +%F).json"

curl -fsSL -D "asr-openapi-$(date +%F).headers" \
  https://asr.aetherpro.us/openapi.json \
  -o "asr-openapi-$(date +%F).json"
curl: (60) SSL: no alternative certificate subject name matches target host name 'studio.aetherpro.us'
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the web page mentioned above.
➜  Aether-Voice-Platform curl -fsSL -D "voice-studio-openapi-$(date +%F).headers" \
  https://asr.aetherpro.us/openapi.json \
  -o "voice-studio-openapi-$(date +%F).json"

curl -fsSL -D "asr-openapi-$(date +%F).headers" \
  https://asr.aetherpro.us/openapi.json \
  -o "asr-openapi-$(date +%F).json"
➜  Aether-Voice-Platform sha256sum voice-ops-openapi-2026-03-16.json > voice-ops-openapi-2026-03-16.sha256
➜  Aether-Voice-Platform mkdir -p openapi_snapshots

while read -r sub; do
  for path in /openapi.json /api/openapi.json /api/v1/openapi.json; do
    url="https://$sub$path"
    base="openapi_snapshots/${sub//./-}-$(date +%F)"
    if curl -k -fsSL -D "${base}.headers" "$url" -o "${base}.json" 2>/dev/null; then
      echo "[saved] $url"
      sha256sum "${base}.json" > "${base}.sha256"
      break
    fi
  done
done < all-subs.txt
zsh: no such file or directory: all-subs.txt
➜  Aether-Voice-Platform ls
Aether-Voice-Build-brainstorming-Notes.md                Motivational-Quotes-ssh-tunnel-command.md
Aether-Voice-M                                           openapi_snapshots
Aether-Voice-Platform-Patent-Grade-Spec-Build-Prompt.md  voiceops-openapi-03-16-2026.json
Aether-Voice-X                                           voice-ops-openapi-2026-03-16.headers
asr-openapi-03-16-2026.json                              voice-ops-openapi-2026-03-16.json
asr-openapi-2026-03-16.headers                           voice-ops-openapi-2026-03-16.sha256
asr-openapi-2026-03-16.json                              voice-ops-openapi.json
Domain-Specific-LLM-Knowledge-Convo.md                   voice-studio-openapi-2026-03-16.headers
Electrical--Docs                                         voice-studio-openapi-2026-03-16.json
GPT-breaking-down-logo-design.md                         voice-studio-openapi.json
➜  Aether-Voice-Platform fd all-subs.txt
all-subs.txt
➜  Aether-Voice-Platform mkdir -p openapi_snapshots                          

while read -r sub; do
  for path in /openapi.json /api/openapi.json /api/v1/openapi.json; do
    url="https://$sub$path"
    base="openapi_snapshots/${sub//./-}-$(date +%F)"
    if curl -k -fsSL -D "${base}.headers" "$url" -o "${base}.json" 2>/dev/null; then
      echo "[saved] $url"
      sha256sum "${base}.json" > "${base}.sha256"
      break
    fi
  done
done < all-subs.txt
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
➜  Aether-Voice-Platform mkdir -p openapi_snapshots

while read -r sub; do
  for path in /openapi.json /api/openapi.json /api/v1/openapi.json; do
    url="https://$sub$path"
    base="openapi_snapshots/${sub//./-}-$(date +%F)"
    if curl -k -fsSL -D "${base}.headers" "$url" -o "${base}.json" 2>/dev/null; then
      echo "[saved] $url"
      sha256sum "${base}.json" > "${base}.sha256"
      break
    fi
  done
done < all-subs.txtmkdir -p openapi_snapshots

while read -r sub; do
  for path in /openapi.json /api/openapi.json /api/v1/openapi.json; do
    url="https://$sub$path"
    base="openapi_snapshots/${sub//./-}-$(date +%F)"
    if curl -k -fsSL -D "${base}.headers" "$url" -o "${base}.json" 2>/dev/null; then
      echo "[saved] $url"
      sha256sum "${base}.json" > "${base}.sha256"
      break
    fi
  done
done < all-subs.txt
zsh: parse error near `-p'
➜  Aether-Voice-Platform while read -r sub; do
  for path in /openapi.json /api/openapi.json /api/v1/openapi.json; do
    url="https://$sub$path"
    base="openapi_snapshots/${sub//./-}-$(date +%F)"
    if curl -k -fsSL -D "${base}.headers" "$url" -o "${base}.json" 2>/dev/null; then
      echo "[saved] $url"
      sha256sum "${base}.json" > "${base}.sha256"
      break
    fi
  done
done < all-subs.txt

zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
➜  Aether-Voice-Platform mkdir -p openapi_snapshots

while read -r sub; do
  for path in /openapi.json /api/openapi.json /api/v1/openapi.json; do
    url="https://$sub$path"
    base="openapi_snapshots/${sub//./-}-$(date +%F)"
    if curl -k -fsSL -D "${base}.headers" "$url" -o "${base}.json" 2>/dev/null; then
      echo "[saved] $url"
      sha256sum "${base}.json" > "${base}.sha256"
      break
    fi
  done
done < all-subs.txt
zsh: command not found: mkdir
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
zsh: command not found: date
➜  Aether-Voice-Platform echo "$PATH"
which mkdir
which date
which curl
which sha256sum
which assetfinder
/api/v1/openapi.json
mkdir not found
date not found
curl not found
sha256sum not found
assetfinder not found
➜  Aether-Voice-Platform source ~/.zshrc
/home/cory/.oh-my-zsh/oh-my-zsh.sh:67: command not found: mkdir
/home/cory/.oh-my-zsh/tools/check_for_upgrade.sh:31: command not found: git
/home/cory/.oh-my-zsh/oh-my-zsh.sh:120: command not found: rm
compdump:136: command not found: mv
/home/cory/.sdkman/bin/sdkman-init.sh:38: command not found: cat
/home/cory/.sdkman/bin/sdkman-init.sh:46: command not found: uname
/home/cory/.sdkman/bin/sdkman-init.sh:79: command not found: find
__sdkman_export_candidate_home:3: command not found: tr
__sdkman_prepend_candidate_to_path:5: command not found: grep
nvm:7: command not found: tr
nvm:7: command not found: tr
➜  Aether-Voice-Platform grep -n 'PATH' ~/.zshrc ~/.bashrc ~/.profile ~/.zprofile 2>/dev/null
➜  Aether-Voice-Platform sudo nano ~/.zshrc
zsh: command not found: sudo
➜  Aether-Voice-Platform nano ~/.zshrc 
zsh: command not found: nano
➜  Aether-Voice-Platform 

