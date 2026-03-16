#!/usr/bin/env bash
set -euo pipefail

# cpu-vm-bootstrap.sh
# Purpose: baseline for general-purpose Ubuntu VMs without GPU assumptions.
# Usage: sudo ./cpu-vm-bootstrap.sh

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

PACKAGES=(
  cloud-init
  curl
  git
  htop
  jq
  qemu-guest-agent
  ripgrep
  rsync
  tmux
  unzip
  vim
)

echo "# Installing CPU VM essentials"
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "${PACKAGES[@]}"

echo "# Enabling qemu-guest-agent improves shutdown and IP reporting in many hypervisors"
systemctl enable --now qemu-guest-agent || true

echo "# Keep the VM clock in sync; drift causes confusing auth and TLS failures"
timedatectl set-ntp true

echo "# Optional: set INSTALL_DEV=1 for compilers and headers"
if [[ "${INSTALL_DEV:-0}" == "1" ]]; then
  apt-get install -y --no-install-recommends build-essential pkg-config python3 python3-pip
fi

echo "# CPU VM bootstrap complete"
