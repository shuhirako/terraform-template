# Root main.tf - Use environment-specific configurations
# 
# This is the root configuration. For actual deployment, navigate to:
# - environments/staging/ for staging environment
# - environments/production/ for production environment
#
# Example:
#   cd environments/staging
#   terraform init
#   terraform apply

terraform {
  required_version = ">= 1.0"
}

# This file serves as documentation for the module structure
# Actual infrastructure should be deployed from environment directories
