# Aliases

Purpose: canonical, scan-first alias list for this repo so you can open one file, decide what is worth using, and avoid an alias graveyard.

## How to use this doc

- Promoted means the command already exists in the executable shell files under `zsh/`.
- Candidate means it came out of `zsh/alias-and-scripts-source.md` and looks useful, but has not been promoted into the shared shell defaults yet.
- Compatibility means it exists today, but it is not necessarily the preferred first alias to reach for.
- Executable source files live in `zsh/system-aliases.zsh`, `zsh/docker-aliases.zsh`, and `zsh/git-aliases.zsh`.
- Brainstorm/source input currently lives in `zsh/alias-and-scripts-source.md`.

## GPU

| Status | Command | Why keep it |
| --- | --- | --- |
| Promoted | `nvwatch` | Live `nvidia-smi` watch for utilization, memory, and process changes. |
| Candidate | `nvproc` | Quick compute-process inventory direct from `nvidia-smi`. |
| Candidate | `drestart` | Shows restart policy for running containers before rebooting a GPU box. |
| Candidate | `gpuenv` | Shows which running containers think they own which GPU. |

## Docker

| Status | Command | Why keep it |
| --- | --- | --- |
| Promoted | `dps` | Running containers with names, status, and ports. |
| Promoted | `dpsa` | All containers with image, status, and ports. |
| Compatibility | `dpa` | Alternate all-container view that favors `RunningFor`. |
| Promoted | `di` | Fast `docker inspect`. |
| Promoted | `dexec` | Safer interactive shell helper that falls back from `bash` to `sh`. |
| Promoted | `dprunesafe` | Routine cleanup without wiping everything. |
| Candidate | `dex` | Shorter raw `docker exec -it`, but less robust than `dexec`. |
| Candidate | `avps` | Filter running containers down to Aether-ish names. |
| Candidate | `avgpu` | Inspect running containers for `NVIDIA_VISIBLE_DEVICES` and `CUDA_VISIBLE_DEVICES`. |
| Candidate | `avlogs` | Fast list of Aether-ish container names before tailing logs. |

## Compose / Service Logs

| Status | Command | Why keep it |
| --- | --- | --- |
| Promoted | `dcu` | `docker compose up -d`. |
| Promoted | `dcd` | `docker compose down`. |
| Promoted | `dcl` | Show the last 200 lines of compose logs. |
| Promoted | `dclf` | Follow compose logs live. |
| Compatibility | `dcp` | Current executable alias for `docker compose ps`. |
| Candidate | `dcps` | Clearer name than `dcp`; evaluate if it should replace `dcp`. |
| Candidate | `cgrep` | Search rendered compose config with `rg`. |
| Candidate | `ctts` | Tail `moss-tts` logs. |
| Candidate | `cttsd` | Tail `moss-ttsd` logs. |
| Candidate | `cvoice` | Tail `moss-voice-generator` logs. |
| Candidate | `casr` | Tail `asr` logs. |
| Candidate | `cgateway` | Tail `gateway` logs. |

## System / Network

| Status | Command | Why keep it |
| --- | --- | --- |
| Promoted | `sfailed` | Show failed systemd units. |
| Promoted | `slist` | Show running services. |
| Promoted | `jboot` | Review boot logs without paging. |
| Promoted | `jfu` | Follow journal output live. |
| Promoted | `jerr` | Show boot-time errors fast. |
| Promoted | `ports` | Listener and port inventory. |
| Promoted | `myip` | Quick public IP check. |
| Promoted | `dfh` | Human-readable disk usage. |
| Compatibility | `dfi` | Inode-focused disk view. |
| Promoted | `memh` | Human-readable memory view. |
| Promoted | `swaph` | Swap summary. |
| Candidate | `duh` | Sorted directory sizes in the current path. |
| Candidate | `psg` | Grep `ps aux`, useful but noisy and easy to misuse. |

## Git

| Status | Command | Why keep it |
| --- | --- | --- |
| Promoted | `gs` | Compact repo status. |
| Promoted | `gl` | Recent graph log. |
| Promoted | `gd` | Working tree diff. |
| Promoted | `gds` | Staged diff. |

## Current policy

- Keep the canonical list short and high-ROI.
- Promote only aliases that survive real use on actual boxes.
- Prefer one strong alias or helper over two near-duplicates unless the second one clearly solves a different problem.
