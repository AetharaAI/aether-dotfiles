# docker-aliases.zsh
# Purpose: Shortcuts for container workflows that come up constantly.
# Usage: source from ~/.zshrc after Docker is installed.

# Running vs all containers. The "format" view is easier to scan quickly.
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"'
alias dpa='docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.RunningFor}}"'

# Common inspect and log helpers.
alias di='docker inspect'
alias dimg='docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}\t{{.CreatedSince}}"'
alias dnet='docker network ls'
alias dvol='docker volume ls'
alias dlogsf='docker logs --tail 200 -f'

# Compose v2 shortcuts. Using "docker compose" avoids dependence on the old
# standalone docker-compose binary.
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcr='docker compose restart'
alias dcl='docker compose logs --tail=200'
alias dclf='docker compose logs --tail 200 -f'
alias dcp='docker compose ps'
alias dcpull='docker compose pull'

# Safe cleanup leaves active images/volumes alone and is suitable for routine
# hygiene on a host you care about.
alias dprunesafe='docker image prune -f && docker container prune -f && docker network prune -f'

# Aggressive cleanup will remove unused images and volumes. Use only when
# reclaiming disk is more important than keeping cached layers around.
alias dprunehard='docker system prune -a --volumes'

dexec() {
  # Open an interactive shell in a running container. Prefer bash when present,
  # but fall back to sh because minimal images often omit bash.
  local container="${1:?usage: dexec <container>}"
  docker exec -it "${container}" sh -lc 'command -v bash >/dev/null 2>&1 && exec bash || exec sh'
}

dports() {
  # Show host/container port mappings for one container or for all containers.
  if [[ -n "${1:-}" ]]; then
    docker port "$1"
  else
    docker ps --format '{{.Names}}' | while read -r name; do
      echo "## ${name}"
      docker port "${name}" || true
      echo
    done
  fi
}

dfailed() {
  # Containers that exited unexpectedly are easy to miss in a busy host.
  docker ps -a --filter 'status=exited' --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}'
}

dspace() {
  # Quick answer for "where did the Docker disk go?"
  docker system df -v
}
