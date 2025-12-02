# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

AWS 3-tier web application infrastructure template using Terraform. Uses modular architecture with reusable modules for VPC, ALB, EC2, RDS MySQL database, and ElastiCache Redis cluster. Can be deployed to any AWS region.

## Architecture

- **Presentation Tier**: Application Load Balancer in public subnets (172.16.32.0/24, 172.16.36.0/24)
- **Application Tier**: EC2 instances in protected subnets with NAT Gateway (172.16.48.0/24, 172.16.52.0/24)
- **Data Tier**: RDS MySQL and ElastiCache Redis in private subnets with VPC-only access (172.16.64.0/24, 172.16.68.0/24)

### Network Details

- **VPC CIDR**: 172.16.0.0/16
- **Multi-AZ**: Availability Zones A and C
- **Public Subnets**: Internet access via Internet Gateway
- **Protected Subnets**: Outbound internet via NAT Gateway, inbound from ALB only
- **Private Subnets**: No internet access, VPC-internal communication only

## Project Structure

```
├── modules/                    # Reusable Terraform modules
│   ├── vpc/                   # VPC, subnets, routing, NAT gateways
│   ├── alb/                   # Application Load Balancer and target groups
│   ├── ec2/                   # EC2 instances and security groups
│   ├── rds/                   # RDS database and security groups
│   └── elasticache/           # ElastiCache Redis cluster
├── environments/              # Environment-specific configurations
│   ├── staging/               # Staging environment
│   └── production/            # Production environment (to be created)
├── versions.tf               # Root provider configuration
├── main.tf                   # Documentation file
└── .gitignore               # Git exclusions
```

## Common Commands

```bash
# Navigate to environment directory first
cd environments/staging

# First-time setup
terraform init

# Plan changes
terraform plan

# Apply infrastructure
terraform apply

# Plan with variables file
terraform plan -var-file="terraform.tfvars"

# Apply with variables file
terraform apply -var-file="terraform.tfvars"

# Destroy infrastructure
terraform destroy

# Format all code (run from root)
terraform fmt -recursive

# Validate configuration
terraform validate

# Show current state
terraform show

# List resources
terraform state list
```

## Setup Instructions

1. Navigate to the environment directory: `cd environments/staging`
2. Copy `terraform.tfvars.example` to `terraform.tfvars`
3. Update variables in `terraform.tfvars`:
   - Set your EC2 key pair name
   - Set secure database password
   - Adjust instance types as needed
4. Initialize: `terraform init`
5. Plan: `terraform plan`
6. Apply: `terraform apply`

## Module Architecture

Each module is self-contained with:
- `main.tf` - Resource definitions
- `variables.tf` - Input variables
- `outputs.tf` - Output values

Modules are designed to be:
- **Reusable**: Can be used across environments
- **Configurable**: Accept parameters for customization
- **Composable**: Work together to build complete infrastructure

## Environment Management

- **Staging**: `environments/staging/` - Development and testing
- **Production**: `environments/production/` - Production deployment (to be created)

Each environment has its own:
- Terraform state
- Variable values
- Provider configuration

## Important Variables

- `key_pair_name`: EC2 key pair for SSH access
- `db_password`: RDS password (sensitive, auto-generated if empty)
- `instance_type`: EC2 instance size
- `db_instance_class`: RDS instance size
- `instance_count`: Number of EC2 instances

## Security Notes

- RDS and ElastiCache are in isolated private subnets
- Security groups implement least-privilege access
- Database password is automatically generated if not provided
- All sensitive outputs are marked as sensitive
- Each environment has separate infrastructure isolation
