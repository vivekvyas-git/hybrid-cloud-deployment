#!/bin/bash
# Public Cloud Deployment Script (AWS EC2 + Docker)
set -e

REPO_URL=${1:-"https://github.com/vivekvyas-git/hybrid-cloud-deployment.git"}

echo "=== [1/3] Updating Code on AWS EC2 ==="
if [ -d "hybrid-cloud-deployment" ]; then
  cd hybrid-cloud-deployment
  git pull
else
  git clone "$REPO_URL" hybrid-cloud-deployment
  cd hybrid-cloud-deployment
fi

echo "=== [2/3] Building & Running Public CloudVault Container ==="
sudo docker build -t cloudvault:latest .
sudo docker rm -f cloudvault-public || true
sudo docker run -d --name cloudvault-public -p 5000:5000 \
  -e DEPLOY_MODE=PUBLIC \
  -e HYPERVISOR_TYPE="AWS Nitro (Type-1)" \
  cloudvault:latest

echo "=== [3/3] Public Cloud Deployment Status ==="
sudo docker ps --filter "name=cloudvault-public"
echo "Public Cloud Live on Port 5000!"