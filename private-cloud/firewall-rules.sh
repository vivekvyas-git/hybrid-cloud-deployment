#!/bin/bash
# Editable Firewall Manager (UFW) for Private Cloud
# Usage:
#   ./firewall-rules.sh init          -> Apply default Private Cloud rules
#   ./firewall-rules.sh allow 8080    -> Open a custom port
#   ./firewall-rules.sh deny 8080     -> Block a custom port
#   ./firewall-rules.sh status        -> View current rules

ACTION=$1
PORT=$2

case "$ACTION" in
  init)
    echo "Applying default Private Cloud firewall rules..."
    sudo ufw allow 22/tcp     # SSH for Jenkins CI/CD
    sudo ufw allow 30005/tcp  # CloudVault Private App (K8s NodePort)
    sudo ufw allow 6443/tcp   # Kubernetes API
    sudo ufw --force enable
    sudo ufw status numbered
    ;;
  allow)
    echo "Allowing port $PORT/tcp..."
    sudo ufw allow "${PORT}/tcp"
    sudo ufw status numbered
    ;;
  deny)
    echo "Blocking port $PORT/tcp..."
    sudo ufw deny "${PORT}/tcp"
    sudo ufw status numbered
    ;;
  status|*)
    sudo ufw status numbered
    ;;
esac