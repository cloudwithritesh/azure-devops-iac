# azure-devops-iac

Creates an Azure resource group and storage account with Terraform, run through HCP Terraform from GitHub Actions.

## Pipeline

| Event | Steps |
|---|---|
| Pull request to `main` | fmt, validate, tflint, checkov, plan (posted as a PR comment) |
| Merge to `main` | fmt, validate, tflint, checkov, plan, apply |

## Setup

HCP Terraform workspace `azure-devops-iac`:
- Workflow: **CLI-driven** (not VCS-connected, otherwise apply from GitHub Actions is blocked)
- Execution mode: Remote
- Environment variables (mark the secret as sensitive): `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, `ARM_TENANT_ID`, `ARM_SUBSCRIPTION_ID`

GitHub repo settings:
- Secret `TF_API_TOKEN`: HCP Terraform team or user token
- Variable `TF_CLOUD_ORGANIZATION`: your HCP Terraform organization name

The service principal needs Contributor on the subscription.

## Local run

```sh
export TF_CLOUD_ORGANIZATION=<org>
terraform login
terraform init
terraform plan
```
