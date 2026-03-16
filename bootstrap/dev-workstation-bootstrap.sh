#!/usr/bin/env bash
set -euo pipefail

# dev-workstation-bootstrap.sh
# Purpose: quality-of-life bootstrap for an Ubuntu workstation used for coding and ops.
# Usage: sudo PRIMARY_USER=$USER ./dev-workstation-bootstrap.sh

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

PACKAGES=(
  bat
  build-essential
  curl
  direnv
  fd-find
  fzf
  git
  htop
  jq
  neovim
  pipx
  ripgrep
  rsync
  shellcheck
  tmux
  tree
  unzip
  wl-clipboard
  zsh
)

echo "# Install workstation tools for editing, scripting, and quick CLI navigation"
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "${PACKAGES[@]}"

echo "# Ensure pipx-installed CLIs end up on the user's PATH"
if [[ -n "${PRIMARY_USER:-}" ]]; then
  sudo -u "${PRIMARY_USER}" pipx ensurepath || true
fi

echo "# Optional extras: browsers, IDEs, and GUI apps are intentionally omitted"
echo "# because they vary per workstation and bloat an otherwise reusable script."

if [[ -n "${PRIMARY_USER:-}" ]]; then
  echo "# Set zsh as default shell for ${PRIMARY_USER}; safe on personal workstations"
  chsh -s "$(command -v zsh)" "${PRIMARY_USER}" || true
fi

echo "# Workstation bootstrap complete"
