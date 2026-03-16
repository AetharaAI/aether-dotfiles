#!/usr/bin/env bash
set -euo pipefail

# gpu-vm-bootstrap.sh
# Purpose: safe starting point for Ubuntu GPU VMs.
# Usage: sudo INSTALL_NVIDIA_DRIVER=1 ./gpu-vm-bootstrap.sh

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

BASE_PACKAGES=(
  build-essential
  curl
  git
  htop
  jq
  pciutils
  python3
  python3-pip
  software-properties-common
  tmux
  ubuntu-drivers-common
  vim
)

echo "# Installing GPU VM baseline packages"
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "${BASE_PACKAGES[@]}"

echo "# Show GPU hardware before touching drivers so you know what the host exposed"
lspci | grep -Ei 'vga|3d|nvidia' || true

if [[ "${INSTALL_NVIDIA_DRIVER:-0}" == "1" ]]; then
  echo "# Autoinstall the recommended Ubuntu-packaged NVIDIA driver"
  ubuntu-drivers devices || true
  ubuntu-drivers autoinstall
fi

if [[ "${INSTALL_NVIDIA_CONTAINER_TOOLKIT:-0}" == "1" ]]; then
  echo "# Install NVIDIA container toolkit only when this VM will run GPU containers"
  curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey \
    | gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg
  curl -fsSL https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list \
    | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#' \
    > /etc/apt/sources.list.d/nvidia-container-toolkit.list
  apt-get update
  apt-get install -y nvidia-container-toolkit
fi

echo "# GPU VM bootstrap complete"
echo "Reboot after driver installation, then verify with: nvidia-smi"
