## Alias's & GPU/Docker scripts , read over and create in an intelligent way.
## 2) `rg` is installed now and working

You proved it, because your later command using `| rg ...` succeeded.

So `ripgrep` is good now.

---

## 3) Best aliases worth keeping

You asked for the ones that actually make sense, not alias cosplay. Good instinct.

Here’s a clean, high-ROI set for your boxes.

### Core Docker / GPU aliases

```bash
alias nvwatch='watch -n 1 nvidia-smi'
alias nvproc='nvidia-smi --query-compute-apps=pid,gpu_uuid,used_memory,process_name --format=csv'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"'
alias dcps='docker compose ps'
alias dcl='docker compose logs --tail=200'
alias dclf='docker compose logs -f'
alias di='docker inspect'
alias dex='docker exec -it'
```

### Aether-specific useful ones

```bash
alias avps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | rg "aethervoice|aether|chatterbox|embed|reranker"'
alias avgpu='docker inspect $(docker ps -q) --format "{{.Name}} -> {{range .Config.Env}}{{println .}}{{end}}" | rg "NVIDIA_VISIBLE_DEVICES|CUDA_VISIBLE_DEVICES"'
alias avlogs='docker ps --format "{{.Names}}" | rg "aethervoice|aether|chatterbox"'
```

### Compose / repo helpers

```bash
alias cgrep='docker compose config | rg'
alias ctts='docker compose logs --tail=200 moss-tts'
alias cttsd='docker compose logs --tail=200 moss-ttsd'
alias cvoice='docker compose logs --tail=200 moss-voice-generator'
alias casr='docker compose logs --tail=200 asr'
alias cgateway='docker compose logs --tail=200 gateway'
```

### System sanity helpers

```bash
alias ports='ss -tulpn'
alias myip='curl -4 ifconfig.me; echo'
alias dfh='df -h'
alias duh='du -sh ./* 2>/dev/null | sort -h'
alias psg='ps aux | grep -i'
```

---

## 4) The exact alias block to hand Codex

Use this. It handles both `bash` and `zsh` without drama.

```bash
# Detect shell rc file
if [ -n "$ZSH_VERSION" ]; then
  RC_FILE="$HOME/.zshrc"
else
  RC_FILE="$HOME/.bashrc"
fi

cat >> "$RC_FILE" <<'EOF'

# --- AetherPro / Docker / GPU aliases ---
alias nvwatch='watch -n 1 nvidia-smi'
alias nvproc='nvidia-smi --query-compute-apps=pid,gpu_uuid,used_memory,process_name --format=csv'

alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"'
alias dcps='docker compose ps'
alias dcl='docker compose logs --tail=200'
alias dclf='docker compose logs -f'
alias di='docker inspect'
alias dex='docker exec -it'

alias avps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | rg "aethervoice|aether|chatterbox|embed|reranker"'
alias avgpu='docker inspect $(docker ps -q) --format "{{.Name}} -> {{range .Config.Env}}{{println .}}{{end}}" | rg "NVIDIA_VISIBLE_DEVICES|CUDA_VISIBLE_DEVICES"'

alias cgrep='docker compose config | rg'
alias ctts='docker compose logs --tail=200 moss-tts'
alias cttsd='docker compose logs --tail=200 moss-ttsd'
alias cvoice='docker compose logs --tail=200 moss-voice-generator'
alias casr='docker compose logs --tail=200 asr'
alias cgateway='docker compose logs --tail=200 gateway'

alias ports='ss -tulpn'
alias dfh='df -h'
alias duh='du -sh ./* 2>/dev/null | sort -h'
alias psg='ps aux | grep -i'
EOF

source "$RC_FILE"
echo "Aliases added to $RC_FILE"
```

That’s the block I’d keep in your dotfiles repo.

---

## 5) What happens when you reboot a Docker box?

This matters, and the answer is very simple:

**Everything stops.**
Then, after boot, **some containers restart automatically** depending on their restart policy.

### On reboot:

* the host OS shuts down
* Docker daemon stops
* all containers stop
* GPU processes die
* model memory is gone
* ports close
* active requests die
* after boot, Docker starts again
* containers with restart policies may come back up

### Whether containers come back depends on this:

Their `restart:` policy in compose, like:

```yaml
restart: unless-stopped
```

or

```yaml
restart: always
```

If they have one of those, they usually come back after reboot.

If they don’t, they stay down until you start them manually.

### Important GPU reality:

Even if containers restart automatically, the models still have to:

* reinitialize CUDA
* re-load into VRAM
* re-open ports
* warm up

So after reboot, your services may be “up” but not actually ready for a minute or three. Distributed lies begin here.

---

## 6) On a GPU VM like yours, reboot specifically means

For your box:

* Chatterbox dies
* embeddings/reranker die
* voxtral dies
* moss dies
* ASR dies
* all VRAM allocations vanish
* on boot, whatever has restart policy comes back
* models reload from disk
* GPU memory gets repopulated

That means a reboot is **safe** in the sense that it won’t corrupt Docker just because containers were running.

But it is **disruptive**, because the whole live stack goes down and has to warm back up.

---

## 7) Before rebooting, do this

This is the grown-up checklist.

### Check restart policy

```bash
docker inspect $(docker ps -q) --format '{{.Name}} -> restart={{.HostConfig.RestartPolicy.Name}}'
```

That tells you which containers auto-return.

### Save current container view

```bash
docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
```

### Save compose status from repo root

```bash
docker compose ps
```

### Optional: save GPU state

```bash
nvidia-smi
```

Then reboot:

```bash
sudo reboot
```

After boot:

```bash
docker ps
nvidia-smi
```

and confirm the stack actually returned.

---

## 8) My recommendation on your reboot

Since the system says a new kernel is installed and you need reboot to load it, the practical move is:

* **don’t reboot in the middle of debugging voice**
* finish the current test cycle
* make sure restart policies are sane
* then reboot intentionally
* verify Docker, NVIDIA, and your stack come back cleanly

Because with GPU boxes, a reboot is not dangerous, but it is a **state wipe**. Great for clean testing, terrible in the middle of a fragile session.

---

## 9) Bash vs Zsh

You’re right: the branch/status candy you like is usually from:

* `zsh`
* `oh-my-zsh`
* theme like `powerlevel10k`

That’s why it feels more informative. Bash is more barebones unless you dress it up.

### Check what shell you’re currently in

```bash
echo $SHELL
```

### Check current interactive shell process

```bash
ps -p $$
```

That’ll tell you whether that VM is actually using bash or zsh.

---

## 10) Your alias doc categories

For your sanity doc, I’d split aliases into just 4 sections:

* **GPU**
* **Docker**
* **Compose / Service Logs**
* **System / Network**

Don’t make a 400-line alias graveyard. That’s how useful tools become landfill.

---

## 11) One more very useful alias for your GPU boxes

This one is worth keeping:

```bash
alias drestart='docker inspect $(docker ps -q) --format "{{.Name}} -> restart={{.HostConfig.RestartPolicy.Name}}"'
```

That answers the reboot question instantly on any box.

And this one too:

```bash
alias gpuenv='docker inspect $(docker ps -q) --format "{{.Name}} -> {{range .Config.Env}}{{println .}}{{end}}" | rg "NVIDIA_VISIBLE_DEVICES|CUDA_VISIBLE_DEVICES"'
```

That shows which running containers think they own which GPU.

That one is pure anti-bullshit.

---

The clean operational truth here is: your alias system is worth formalizing, `ripgrep` is working, the earlier inspect error was just bad names, and rebooting a Docker GPU host is fine as long as you treat it like a controlled outage instead of a casual button press.

