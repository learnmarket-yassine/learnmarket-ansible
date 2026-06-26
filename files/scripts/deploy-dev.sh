#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "Deploying to DEV..."
echo ""

ansible-playbook \
  -i inventory/dev \
  playbooks/deploy.yml \
  "$@"