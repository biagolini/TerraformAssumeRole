# Terraform Assume Role POC

This project demonstrates how to enforce project-specific IAM roles in Terraform deployments using role assumption and explicit deny policies.

## About This Project

This is a companion repository for the blog post **"Enforcing Project-Specific IAM Roles in Terraform: A Second Layer of Protection"** by Carlos Biagolini.

📖 **Read the full article:** [https://medium.com/@biagolini](https://medium.com/@biagolini)

The tutorial explains how to add an additional security layer to Terraform pipelines by forcing role assumption and using explicit deny policies to prevent cross-project state file access.

## Quick Start

### 1. Set Environment Variables

```bash
# Copy the example file
cp environments/dev/example.env environments/dev/.env

# Edit .env with your actual values
# Then source it:
source environments/dev/.env
```

### 2. Initialize and Deploy

```bash
cd environments/dev

terraform init \
  -backend-config="bucket=<your-bucket-name>" \
  -backend-config="key=<your-project-key>/terraform.tfstate" \
  -backend-config="region=us-east-1" \
  -backend-config="dynamodb_table=<your-lock-table>"

terraform plan
terraform apply
```

## Understanding TF_VAR_

Terraform automatically reads environment variables prefixed with `TF_VAR_` and maps them to Terraform variables:

- `TF_VAR_aws_region` → `var.aws_region`
- `TF_VAR_project_name` → `var.project_name`

This allows you to override default values without hardcoding them in your code.

## Full Tutorial

For a complete walkthrough, see [terraform_assume_role_tutorial.md](terraform_assume_role_tutorial.md)

## GitHub Actions Configuration

To use the GitHub Actions pipeline (`.github/workflows/production.yml`), add the following secrets in your repository:

**Settings → Secrets and Variables → Actions → New repository secret**

| Secret Name | Example Value | Description |
|------------|---------------|-------------|
| `AWS_ROLE_ARN` | `arn:aws:iam::123456789012:role/TerraformExecutionRole-Dev` | IAM role ARN for GitHub Actions OIDC authentication and Terraform execution |
| `AWS_REGION` | `us-east-1` | AWS region where resources will be deployed |
| `TERRAFORM_STATE_BUCKET` | `my-company-terraform-state` | S3 bucket name for storing Terraform state files |
| `TERRAFORM_STATE_KEY` | `my-project/dev/terraform.tfstate` | Path to the state file within the S3 bucket |
| `TERRAFORM_LOCK_TABLE` | `terraform-lock-table` | DynamoDB table name for state locking (optional but recommended) |

---

## Kiro CLI Integration

This project includes configuration for **Kiro CLI**, an AI assistant built by AWS to help with infrastructure development.

### What is the `.kiro` folder?

The `.kiro` directory contains agent configurations that extend Kiro's capabilities through Model Context Protocol (MCP) servers. This project is configured with:

- **AWS Documentation MCP Server**: Provides access to AWS service documentation
- **AWS Knowledge MCP Server**: Offers AWS best practices and knowledge base
- **Terraform MCP Server**: Assists with Terraform-specific operations and syntax

### Using Kiro CLI

To start an AI-assisted session with the local agent configuration:

```bash
kiro-cli chat --agent local-agent
```

This launches Kiro with enhanced capabilities for AWS and Terraform development, making it easier to work with this project's infrastructure code.