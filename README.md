# LearnMarket Ansible

Production-grade infrastructure automation for LearnMarket EdTech platform.

## Quick Start

### Prerequisites

- Ansible 2.15+
- Python 3.9+
- SSH access to EC2 instances
- AWS CLI configured

### Setup

\`\`\`bash
# Install collections
ansible-galaxy install -r requirements.yml -p collections/

# Update IP from Terraform
./files/scripts/update-ip.sh

# Bootstrap server (first time)
ansible-playbook playbooks/site.yml

# Daily deployment
ansible-playbook playbooks/deploy.yml
\`\`\`

## Architecture

\`\`\`
GitHub → CI/CD → Docker Hub → Ansible → EC2 + Docker → RDS
\`\`\`

## Roles

| Role | Purpose | Idempotent |
|------|---------|------------|
| common | System base packages | Yes |
| security | SSH hardening, fail2ban | Yes |
| docker | Docker + Compose plugin | Yes |
| nginx | Reverse proxy + rate limiting | Yes |
| ssl | Let's Encrypt + auto-renewal | Yes |
| monitoring | CloudWatch agent | Yes |
| app | LearnMarket backend | Yes |
| backup | Automated RDS snapshots | Yes |

## Environments

- \`inventory/dev/\` - Development
- \`inventory/staging/\` - Staging
- \`inventory/production/\` - Production

## Common Tasks

\`\`\`bash
# Run specific role only
ansible-playbook playbooks/site.yml --tags nginx

# Skip a role
ansible-playbook playbooks/site.yml --skip-tags backup

# Dry run
ansible-playbook playbooks/site.yml --check --diff

# Production deployment
ansible-playbook -i inventory/production playbooks/deploy.yml
\`\`\`

## Secret Management

Secrets are encrypted with ansible-vault:

\`\`\`bash
# Edit secrets
ansible-vault edit vars/secrets.yml

# View secrets
ansible-vault view vars/secrets.yml
\`\`\`