#!/bin/bash
# Editable AWS Security Group Rules Manager (Public Cloud Firewall)
# Usage:
#   ./security-group-rules.sh allow <SECURITY_GROUP_ID> <PORT>
#   ./security-group-rules.sh deny  <SECURITY_GROUP_ID> <PORT>

ACTION=$1
SG_ID=$2
PORT=$3
REGION="ap-southeast-2"

if [ "$ACTION" = "allow" ]; then
  echo "Allowing TCP port $PORT on Security Group $SG_ID..."
  aws ec2 authorize-security-group-ingress \
    --region "$REGION" --group-id "$SG_ID" \
    --protocol tcp --port "$PORT" --cidr 0.0.0.0/0
elif [ "$ACTION" = "deny" ]; then
  echo "Revoking TCP port $PORT on Security Group $SG_ID..."
  aws ec2 revoke-security-group-ingress \
    --region "$REGION" --group-id "$SG_ID" \
    --protocol tcp --port "$PORT" --cidr 0.0.0.0/0
else
  echo "Usage: ./security-group-rules.sh [allow|deny] <SG_ID> <PORT>"
fi
