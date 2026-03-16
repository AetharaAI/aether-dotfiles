#!/usr/bin/env bash
set -euo pipefail

# docker-host-bootstrap.sh
# Purpose: install Docker Engine from Docker's official apt repo with sane host tooling.
# Usage: sudo PRIMARY_USER=$USER ./docker-host-bootstrap.sh

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

echo "# Remove old distro-packaged Docker components that often conflict"
apt-get remove -y docker docker-engine docker.io containerd runc || true

echo "# Install prerequisites for Docker's official repository"
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  ca-certificates curl gnupg jq tmux uidmap vim

install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg

source /etc/os-release
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME} stable" \
  > /etc/apt/sources.list.d/docker.list

echo "# Install Docker Engine, CLI, Compose plugin, and Buildx"
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  containerd.io docker-buildx-plugin docker-ce docker-ce-cli docker-compose-plugin

systemctl enable --now docker

if [[ -n "${PRIMARY_USER:-}" ]]; then
  echo "# Allow ${PRIMARY_USER} to use docker without sudo after next login"
  usermod -aG docker "${PRIMARY_USER}"
fi

mkdir -p /etc/docker
cat >/etc/docker/daemon.json <<'EOF'
{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "10m",
    "max-file": "5"
  },
  "live-restore": true
}
EOF

systemctl restart docker

echo "# Docker host bootstrap complete"
docker version
