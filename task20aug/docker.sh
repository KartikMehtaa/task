#!/bin/bash

set -e

echo "=== Updating system ==="
sudo apt-get update

echo "=== Installing prerequisites ==="
sudo apt-get install -y ca-certificates curl

echo "=== Adding Docker GPG key ==="
sudo install -m 0755 -d /etc/apt/keyrings

sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc

sudo chmod a+r /etc/apt/keyrings/docker.asc

echo "=== Adding Docker repository ==="
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "=== Installing Docker ==="
sudo apt-get update

sudo apt-get install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

echo "=== Starting Docker ==="
sudo systemctl enable --now docker

echo "=== Adding current user to Docker group ==="
sudo usermod -aG docker "$USER"

echo "=== Versions ==="
sudo docker --version
sudo docker compose version

echo "=== Testing Docker ==="
sudo docker run --rm hello-world

echo ""
echo "Docker and Docker Compose installed successfully."
echo "Log out and log back in for 'docker' commands without sudo."
