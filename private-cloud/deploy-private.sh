#!/bin/bash
# Private Cloud Deployment Script (Docker + k3s Kubernetes)
# Usage: bash private-cloud/deploy-private.sh "VirtualBox (Type-2)"
set -e

HYPERVISOR=${1:-"VirtualBox (Type-2)"}

echo "=== [1/4] Building Docker Image for CloudVault ==="
sudo docker build -t cloudvault:latest ./app

echo "=== [2/4] Loading Docker Image into Kubernetes (k3s) ==="
sudo docker save cloudvault:latest | sudo k3s ctr images import -

echo "=== [3/4] Deploying to Private Kubernetes Cluster ($HYPERVISOR) ==="
sudo k3s kubectl apply -f private-cloud/k8s-deployment.yaml
sudo k3s kubectl set env deployment/cloudvault-private HYPERVISOR_TYPE="$HYPERVISOR"
sudo k3s kubectl rollout restart deployment/cloudvault-private
sudo k3s kubectl rollout status deployment/cloudvault-private

echo "=== [4/4] Private Cloud Deployment Status ==="
sudo k3s kubectl get pods,svc
echo "Private Cloud Live at: http://localhost:5000"