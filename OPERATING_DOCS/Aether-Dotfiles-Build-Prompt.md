I’m building a personal operator toolkit repo called `aether-dotfiles` for my Linux machines, VMs, and infra work. Treat this like a master electrician’s everyday tool pouch: practical, heavily used, reusable, and commented.

I want you to generate production-practical starter templates, cheat sheets, and scripts for the following folders in this repo:

- `bootstrap/`
- `docker/`
- `git/`
- `nginx/`
- `operations/`
- `ssh/`
- `tmux/`
- `zsh/`

Rules:
1. Everything must be highly practical, copy-pasteable, and clearly commented.
2. Every command block and config example must include comments explaining what it does and when to use it.
3. Prefer real-world operator usefulness over completeness.
4. Do not give me toy examples.
5. Organize the output by folder.
6. For each file, give me:
   - filename
   - purpose
   - full contents
   - short usage notes
7. Use sane defaults for Ubuntu/Linux and self-hosted dev/server environments.
8. If something should exist as a `.md` cheat sheet instead of a script/config, choose the better format and explain why briefly.
9. When relevant, give both “safe routine usage” and “be careful / destructive” variants.
10. Keep naming clean and consistent.

What I want in each folder:

## `zsh/`
Create:
- `shell-inspect.zsh`
- `docker-aliases.zsh`
- `git-aliases.zsh`
- `system-aliases.zsh`

These should contain useful aliases/functions like:
- `ll`, `dus`, `du1`, `countf`, `counta`, `inspecthelp`, `inspect`
- useful Docker shortcuts
- useful Git shortcuts
- useful Linux/systemctl/journalctl/port inspection shortcuts

## `docker/`
Create practical files for:
- common Docker and Docker Compose commands I repeatedly need
- cleanup commands
- safe cleanup vs aggressive cleanup
- logs, exec, images, volumes, networks, prune, inspect
- “what is using space?” commands
- commands for checking running containers and failed containers

Suggested files:
- `useful-commands.md`
- `cleanup-cheatsheet.md`
- `space-troubleshooting.md`

## `git/`
Create:
- `useful-commands.md`
- `huggingface-git-notes.md`

Include:
- common Git commands I actually use
- branch/status/log/diff/reset/revert basics
- safe undo vs dangerous undo
- pushing, pulling, stashing
- notes about how Hugging Face repos/spaces use Git
- cloning, committing, pushing, auth reminders

## `nginx/`
This is a high-priority folder.

Create heavily commented templates for:
- basic HTTP site before Certbot
- HTTPS reverse proxy after Certbot
- websocket proxy config
- streaming/SSE-friendly reverse proxy
- API reverse proxy with proper forwarded headers
- a practical “app behind nginx” example
- a practical “voice or realtime app behind nginx” example if useful

Suggested files:
- `http-pre-certbot.conf`
- `https-post-certbot.conf`
- `websocket-proxy.conf`
- `streaming-api.conf`
- `reverse-proxy-example.conf`

Include comments explaining:
- what each block does
- why specific proxy headers matter
- websocket upgrade headers
- certbot-related server block flow
- common mistakes

## `bootstrap/`
Create starter bootstrap scripts for:
- base Ubuntu machine
- CPU VM
- GPU VM
- Docker host
- dev workstation

Suggested files:
- `ubuntu-base-bootstrap.sh`
- `cpu-vm-bootstrap.sh`
- `gpu-vm-bootstrap.sh`
- `docker-host-bootstrap.sh`
- `dev-workstation-bootstrap.sh`

Include:
- package install structure
- comments
- safe defaults
- separation between required vs optional installs
- useful operator tooling
- shell quality-of-life
- system utilities

## `operations/`
This folder is very important.

Create files for:
1. routine monthly cleanup / system hygiene
2. system inspection / troubleshooting
3. service troubleshooting
4. ports, sockets, listeners, processes, logs, disk, memory, and failed services
5. audio troubleshooting basics for Linux desktop/server environments, including PipeWire / PulseAudio / systemd-user service restart patterns

Suggested files:
- `monthly-cleanup.md`
- `system-inspection.md`
- `service-troubleshooting.md`
- `audio-troubleshooting.md`
- `log-and-port-cheatsheet.md`

I specifically want:
- the cleanup commands I tend to ask for every few weeks
- safe cleanup vs more aggressive cleanup
- commands for apt cleanup, Docker cleanup, cache cleanup, journal cleanup, temp cleanup, disk usage checks
- commands to inspect ports and listeners
- commands for `systemctl`, `journalctl`, failed units, service restarts
- commands to troubleshoot microphone/audio stack issues
- commands to inspect/restart PipeWire, PulseAudio compatibility layers, and related user services
- commands to inspect what process is bound to a port
- commands to inspect memory, swap, disk, and inode usage

## `ssh/`
Create:
- `config.template`
- `useful-commands.md`

Include:
- multi-host SSH config examples
- Host aliases
- IdentityFile usage
- port forwarding examples
- agent forwarding warnings
- copying files with scp
- rsync examples
- notes for people managing several Linux boxes

## `tmux/`
Create:
- `.tmux.conf`
- `useful-commands.md`

Include:
- sane defaults
- mouse mode if useful
- splits, session management, pane navigation
- persistent operator workflow basics

Output format:
- Start with a proposed repo tree.
- Then go folder by folder.
- For each file, provide the full contents in a code block.
- Keep everything commented and operator-friendly.
- At the end, give me a recommended order to add these files to the repo so I get the fastest practical value first.

Important:
- Assume I am technical and hands-on, but I want things explained plainly.
- Optimize for real usage on Ubuntu/Linux systems, self-hosted stacks, Docker, reverse proxies, and AI/voice infrastructure.
- Avoid unnecessary complexity.
- Comments should explain the “why,” not just the “what.”


** Notes: I also want Tailscale info, possibly it's own directory.
 and in the operations directory a doc on creating ssh tunnels like ssh -L 9001:127.0.0.1:9001 ubuntu@100.83.254.6 that I used to see my mini io bucket UI and i can use it for the LiteLLM config, shit that's another one, all info on LiteLLM including the most up to date info on all those setting and things that the UI/Dashboard that I now have access to openes up.
