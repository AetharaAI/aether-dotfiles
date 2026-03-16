# system-aliases.zsh
# Purpose: Fast Linux and systemd shortcuts for routine operator work.
# Usage: source from ~/.zshrc.

# Service and journal shortcuts.
alias sfailed='systemctl --failed'
alias slist='systemctl list-units --type=service --state=running'
alias jboot='journalctl -b --no-pager'
alias jfu='journalctl -fu'
alias jerr='journalctl -p err -b --no-pager'

# Network and port inspection.
alias ports='sudo ss -lntup'
alias portsd='sudo ss -lntup | sort -k5'
alias listeners='sudo lsof -i -P -n | grep LISTEN'
alias myip='hostname -I'
alias pubip='curl -4 ifconfig.me && echo'

# Disk, memory, and process inspection.
alias dfh='df -hT'
alias dfi='df -ih'
alias memh='free -h'
alias swaph='swapon --show'
alias nvwatch='watch -n 1 nvidia-smi'
alias pst='ps auxf'
alias psmem='ps aux --sort=-%mem | head -n 20'
alias pscpu='ps aux --sort=-%cpu | head -n 20'

# Safer restarts and log tails should be functions because they need args.
srestart() {
  local svc="${1:?usage: srestart <service>}"
  sudo systemctl restart "${svc}"
  sudo systemctl status "${svc}" --no-pager -l
}

sjournal() {
  local svc="${1:?usage: sjournal <service>}"
  sudo journalctl -u "${svc}" -n 200 --no-pager
}

pidi() {
  # Show the process bound to a given port, both from ss and lsof, because the
  # two tools present different details and having both saves time.
  local port="${1:?usage: pidi <port>}"
  sudo ss -lntup "( sport = :${port} )"
  echo
  sudo lsof -iTCP:"${port}" -sTCP:LISTEN -P -n
}
