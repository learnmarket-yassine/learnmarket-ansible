#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$(cd "$SCRIPT_DIR/../.." && pwd)"

# Double confirmation prod
echo "⚠️  PRODUCTION DEPLOYMENT ⚠️"
echo ""
read -p "Type 'deploy-production' to confirm: " confirm

if [ "$confirm" != "deploy-production" ]; then
  echo "Cancelled"
  exit 1
fi

echo ""
echo "Deploying to PRODUCTION..."
echo ""

ansible-playbook \
  -i inventory/production \
  playbooks/deploy.yml \
  "$@"