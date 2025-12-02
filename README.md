# AWS 3-Tier Web Application Infrastructure Template

A production-ready Terraform template for deploying a scalable 3-tier web application infrastructure on AWS.

## Architecture Overview

This template implements a standard 3-tier architecture:

- **Presentation Tier**: Application Load Balancer (ALB) in public subnets for traffic distribution
- **Application Tier**: EC2 instances in protected subnets (with NAT Gateway for outbound internet access)
- **Data Tier**: RDS MySQL and ElastiCache Redis in isolated private subnets (VPC-only access)

### Network Architecture

- **VPC CIDR**: 172.16.0.0/16
- **Multi-AZ Deployment**: Across 2 availability zones (A and C)

**Subnet Layout:**
- **Public Subnets** (ALB, NAT Gateways):
  - AZ-A: 172.16.32.0/24
  - AZ-C: 172.16.36.0/24
- **Protected Subnets** (EC2 - outbound via NAT):
  - AZ-A: 172.16.48.0/24
  - AZ-C: 172.16.52.0/24
- **Private Subnets** (RDS, ElastiCache - VPC-only access):
  - AZ-A: 172.16.64.0/24
  - AZ-C: 172.16.68.0/24

## Features

- Modular Terraform design for reusability
- Multi-AZ deployment for high availability
- Network isolation with VPC and subnet segmentation
- Security groups with least-privilege access
- Auto-scaling capable architecture
- Support for multiple environments (staging, production)
- Automated database password generation
- Configurable instance types and sizes

## Project Structure

```
.
├── modules/                      # Reusable Terraform modules
│   ├── vpc/                     # VPC, subnets, routing, NAT gateways
│   ├── alb/                     # Application Load Balancer and target groups
│   ├── ec2/                     # EC2 instances and security groups
│   ├── rds/                     # RDS MySQL database and security groups
│   └── elasticache/             # ElastiCache Redis cluster
├── environments/                # Environment-specific configurations
│   ├── staging/                 # Staging environment
│   └── production/              # Production environment (template)
├── versions.tf                  # Root provider configuration
├── main.tf                      # Documentation file
├── CLAUDE.md                    # Claude Code instructions
└── README.md                    # This file
```

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- AWS Account with appropriate permissions
- AWS CLI configured with credentials
- EC2 Key Pair for SSH access (create in AWS Console)

## Quick Start

### 1. Clone and Navigate

```bash
cd environments/staging
```

### 2. Configure Variables

Copy the example configuration:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and update the following:

```hcl
project_name = "yourproject"      # Your project name
environment  = "staging"          # Environment name
aws_region   = "ap-northeast-1"   # Your preferred AWS region

# Update these critical values:
key_pair_name  = "your-key-pair-name"     # Your EC2 key pair
db_password    = "your-secure-password"   # Secure database password
```

### 3. Deploy Infrastructure

```bash
# Initialize Terraform
terraform init

# Review planned changes
terraform plan

# Apply infrastructure
terraform apply
```

Type `yes` when prompted to confirm deployment.

### 4. Access Outputs

After successful deployment, Terraform will output important information:

```bash
# View all outputs
terraform output

# View specific output
terraform output alb_dns_name
```

## Configuration

### Key Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `project_name` | Project name for resource naming | `myproject` |
| `environment` | Environment name (staging/production) | `staging` |
| `aws_region` | AWS region for deployment | `ap-northeast-1` |
| `vpc_cidr` | VPC CIDR block | `172.16.0.0/16` |
| `availability_zones` | List of AZs to use | `["ap-northeast-1a", "ap-northeast-1c"]` |
| `instance_count` | Number of EC2 instances | `2` |
| `instance_type` | EC2 instance type | `t3.micro` |
| `db_instance_class` | RDS instance class | `db.t3.micro` |
| `cache_node_type` | ElastiCache node type | `cache.t3.micro` |

See `environments/staging/variables.tf` for the complete list of configurable variables.

### Customizing for Your Region

Update the `aws_region` and `availability_zones` in `terraform.tfvars`:

```hcl
aws_region         = "us-east-1"
availability_zones = ["us-east-1a", "us-east-1b"]
```

## Common Operations

### Viewing Current State

```bash
terraform show           # Show current state
terraform state list     # List all resources
```

### Updating Infrastructure

```bash
# After modifying variables or configuration
terraform plan
terraform apply
```

### Destroying Infrastructure

```bash
terraform destroy
```

**Warning**: This will permanently delete all resources. Use with caution.

### Formatting Code

```bash
# Format all Terraform files
terraform fmt -recursive
```

### Validating Configuration

```bash
terraform validate
```

## Production Deployment

To create a production environment:

1. Copy the staging environment:
   ```bash
   cp -r environments/staging environments/production
   ```

2. Update `terraform.tfvars` in the production directory:
   ```hcl
   environment = "production"
   enable_deletion_protection = true
   skip_final_snapshot = false
   backup_retention_period = 30
   ```

3. Deploy from the production directory:
   ```bash
   cd environments/production
   terraform init
   terraform apply
   ```

## Module Architecture

Each module is designed to be:

- **Self-contained**: All related resources grouped together
- **Reusable**: Can be used across multiple environments
- **Configurable**: Accepts input variables for customization
- **Well-documented**: Clear variable descriptions and outputs

### Module Structure

Each module follows this structure:

```
module/
├── main.tf         # Resource definitions
├── variables.tf    # Input variables
└── outputs.tf      # Output values
```

## Security Considerations

- Database and cache are deployed in private subnets with no internet access
- Security groups implement least-privilege access rules
- Database credentials should be managed securely (consider AWS Secrets Manager)
- Enable deletion protection for production ALB
- Use strong database passwords
- Regularly update instance AMIs
- Consider enabling encryption at rest for RDS

## Troubleshooting

### Common Issues

**Issue**: `Error: creating EC2 Instance: InvalidKeyPair.NotFound`
**Solution**: Ensure the key pair name exists in your AWS account and region.

**Issue**: `Error: creating DB Instance: DBSubnetGroupDoesNotCoverEnoughAZs`
**Solution**: Ensure your selected availability zones support RDS.

**Issue**: Terraform state lock errors
**Solution**: Consider using remote state with DynamoDB locking.

## Cost Optimization

For development/testing:

- Use smaller instance types (`t3.micro`, `t3.small`)
- Reduce the number of instances
- Enable `skip_final_snapshot = true`
- Set shorter `backup_retention_period`

For production:

- Right-size instances based on actual usage
- Use Reserved Instances or Savings Plans
- Enable CloudWatch monitoring to track costs
- Consider using Aurora Serverless for variable workloads

## Contributing

This is a template repository. Customize it for your specific needs:

1. Fork or clone this repository
2. Modify modules and configurations
3. Add additional modules as needed
4. Update documentation

## License

This template is provided as-is for use in your projects.

## Support

For issues and questions:

- Check AWS documentation for service-specific questions
- Review Terraform documentation for syntax and features
- Consult the `CLAUDE.md` file when using Claude Code

## Additional Resources

- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)
