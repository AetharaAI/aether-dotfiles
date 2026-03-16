# shell-inspect.zsh
# Purpose: Quick inspection helpers for the shell you actually use every day.
# Usage: source this file from ~/.zshrc or from a loader in ~/.zshrc.d/.

# Human-friendly listings are the default because these helpers are for
# interactive work, not for scripts.
alias ll='ls -lah --group-directories-first'
alias la='ls -lah'
alias l='ls -CF'

# Disk usage helpers. These are fast answers for "what is eating space here?"
alias dus='du -sh ./*(N) 2>/dev/null | sort -h'
alias du1='du -h --max-depth=1 . 2>/dev/null | sort -h'

# Count files vs all entries. Useful before bulk moves or cleanups.
countf() {
  find "${1:-.}" -type f 2>/dev/null | wc -l
}

counta() {
  find "${1:-.}" -mindepth 1 2>/dev/null | wc -l
}

# Print a short help block instead of making you remember every helper name.
inspecthelp() {
  cat <<'EOF'
inspect helpers
  ll                  - long listing with hidden files
  dus                 - per-entry size summary for current directory
  du1                 - max-depth=1 size summary for current directory
  countf [path]       - count files under path
  counta [path]       - count all entries under path
  inspect <target>    - inspect a path, process, port, url, image, or archive

inspect examples
  inspect .
  inspect 8080
  inspect nginx
  inspect https://example.com
  inspect /var/log/syslog
  inspect image:ubuntu:24.04
EOF
}

# "inspect" is intentionally opinionated. It tries the most common operator
# paths first so you can ask one command for several classes of objects.
inspect() {
  local target="${1:-}"

  if [[ -z "${target}" ]]; then
    inspecthelp
    return 1
  fi

  if [[ "${target}" =~ '^[0-9]+$' ]]; then
    echo "# Processes listening on TCP/UDP port ${target}"
    sudo ss -lntup "( sport = :${target} )"
    return
  fi

  if [[ "${target}" == http://* || "${target}" == https://* ]]; then
    echo "# HTTP headers and redirect chain for ${target}"
    curl -I -L --max-redirs 5 --connect-timeout 5 "${target}"
    return
  fi

  if [[ "${target}" == image:* ]]; then
    local image_ref="${target#image:}"
    echo "# docker image inspect ${image_ref}"
    docker image inspect "${image_ref}"
    return
  fi

  if [[ -d "${target}" ]]; then
    echo "# Directory summary for ${target}"
    du -h --max-depth=1 "${target}" 2>/dev/null | sort -h
    echo
    echo "# Entry count"
    counta "${target}"
    return
  fi

  if [[ -f "${target}" ]]; then
    echo "# File type"
    file "${target}"
    echo
    echo "# File stat"
    stat "${target}"
    echo
    case "${target}" in
      *.log|*.txt|*.md|*.conf|*.yaml|*.yml|*.json|*.zsh|*.sh)
        echo "# Tail preview"
        tail -n 40 "${target}"
        ;;
      *.tar|*.tar.gz|*.tgz|*.zip)
        echo "# Archive listing"
        if [[ "${target}" == *.zip ]]; then
          unzip -l "${target}"
        else
          tar -tf "${target}" | head -n 200
        fi
        ;;
    esac
    return
  fi

  if command -v systemctl >/dev/null 2>&1 && systemctl list-unit-files --type=service 2>/dev/null | grep -q "^${target}\.service"; then
    echo "# Service status for ${target}.service"
    systemctl status "${target}.service" --no-pager
    return
  fi

  if pgrep -fa -- "${target}" >/dev/null 2>&1; then
    echo "# Matching processes"
    pgrep -fa -- "${target}"
    return
  fi

  echo "inspect: no built-in rule matched '${target}'" >&2
  echo "Try: file path, directory, port number, service name, process pattern, or URL." >&2
  return 1
}
