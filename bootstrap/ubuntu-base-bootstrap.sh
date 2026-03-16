#!/usr/bin/env bash
set -euo pipefail

# ubuntu-base-bootstrap.sh
# Purpose: build a sane Ubuntu baseline for servers, VMs, or lab machines.
# Usage: sudo ./ubuntu-base-bootstrap.sh

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

REQUIRED_PACKAGES=(
  acl
  apt-transport-https
  ca-certificates
  curl
  dnsutils
  git
  gnupg
  htop
  iftop
  iotop
  jq
  lsb-release
  mtr-tiny
  ncdu
  net-tools
  nfs-common
  ripgrep
  rsync
  smartmontools
  software-properties-common
  sudo
  tmux
  traceroute
  tree
  unzip
  vim
  wget
  zsh
)

OPTIONAL_PACKAGES=(
  btop
  fd-find
  lm-sensors
  plocate
  silversearcher-ag
)

apt_install() {
  # --no-install-recommends keeps base hosts lean and predictable.
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "$@"
}

echo "# Refreshing apt metadata and applying safe upgrades"
apt-get update
apt-get upgrade -y

echo "# Installing required operator packages"
apt_install "${REQUIRED_PACKAGES[@]}"

if [[ "${INSTALL_OPTIONAL:-0}" == "1" ]]; then
  echo "# Installing optional quality-of-life packages"
  apt_install "${OPTIONAL_PACKAGES[@]}"
fi

echo "# Enabling a basic firewall with only OpenSSH allowed"
ufw allow OpenSSH
ufw --force enable

echo "# Setting timezone is left explicit because hidden timezone changes are annoying"
timedatectl status

echo "# Bootstrap complete"
echo "Next steps:"
echo "  1. Create your non-root operator user if needed."
echo "  2. Add your SSH keys."
echo "  3. Source zsh/ and tmux/ config from this repo."
