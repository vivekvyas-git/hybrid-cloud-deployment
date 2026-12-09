#!/bin/bash
# Private Cloud Node Setup Script (Debian/Ubuntu/Kali on VirtualBox/VMware/KVM)
set -e

echo "=== [1/4] Updating system & installing SSH, Docker, UFW ==="
sudo apt update
sudo apt install -y openssh-server ufw curl docker.io

echo "=== [2/4] Enabling SSH and Docker services ==="
sudo systemctl enable --now ssh
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"

echo "=== [3/4] Installing Lightweight Kubernetes (k3s) ==="
curl -sfL https://get.k3s.io | sh -
sudo ln -sf /usr/local/bin/k3s /usr/bin/k3s
sudo ln -sf /usr/local/bin/kubectl /usr/bin/kubectl

echo "=== [4/4] Verifying Kubernetes Node ==="
sudo k3s kubectl get nodes
echo "Private Cloud Server Ready!"