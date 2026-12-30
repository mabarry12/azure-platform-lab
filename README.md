# Azure platform lab
A small Azure environment built with Terraform.
## What it builds
- A VNet with app, data and management subnets, from a reusable module
- Network security groups that deny VNet traffic to the app and data subnets by default
- A Key Vault that uses Azure RBAC
- Remote state in Azure Storage, with locking
## Traffic allowed
- Internet to app: HTTPS (443)
- App to data: SQL (1433)
- Management to app: SSH (22)
## Design choices
- Azure allows traffic inside a VNet by default, so explicit deny rules close that gap
- Secret values are set outside Terraform, so they are not stored in state
- Tested by destroying and rebuilding the full environment from code
## Pipeline
- Every pull request runs format, validate and plan
- Changes reach Azure only from main, after a manual approval
- Azure DevOps signs in with workload identity federation, so no password is stored
## What I would add for production
- Private endpoint and purge protection for Key Vault
- Separate environments
