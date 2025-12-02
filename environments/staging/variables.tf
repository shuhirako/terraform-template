variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "myproject"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "staging"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-1"
}

# VPC Configuration
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "172.16.0.0/16"
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["ap-northeast-1a", "ap-northeast-1c"]
}

variable "ssh_allowed_cidrs" {
  description = "List of CIDR blocks allowed to SSH into EC2 instances"
  type        = list(string)
  default     = []
}

# ALB Configuration
variable "enable_deletion_protection" {
  description = "Enable deletion protection for ALB"
  type        = bool
  default     = false
}

variable "health_check_healthy_threshold" {
  description = "Health check healthy threshold"
  type        = number
  default     = 2
}

variable "health_check_unhealthy_threshold" {
  description = "Health check unhealthy threshold"
  type        = number
  default     = 2
}

variable "health_check_timeout" {
  description = "Health check timeout"
  type        = number
  default     = 5
}

variable "health_check_interval" {
  description = "Health check interval"
  type        = number
  default     = 30
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
  default     = "/"
}

variable "health_check_matcher" {
  description = "Health check response codes"
  type        = string
  default     = "200"
}

# EC2 Configuration
variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "EC2 Key Pair name"
  type        = string
  default     = ""
}

# Bastion Configuration
variable "bastion_instance_type" {
  description = "Bastion instance type"
  type        = string
  default     = "t3.micro"
}

variable "bastion_enable_eip" {
  description = "Enable Elastic IP for bastion"
  type        = bool
  default     = true
}

# RDS Configuration
variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
  default     = ""
}

variable "backup_retention_period" {
  description = "Backup retention period"
  type        = number
  default     = 7
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot"
  type        = bool
  default     = true
}

# ElastiCache Configuration
variable "cache_node_type" {
  description = "ElastiCache node type"
  type        = string
  default     = "cache.t3.micro"
}

variable "cache_num_nodes" {
  description = "Number of cache nodes"
  type        = number
  default     = 1
}

# Route53 Configuration
variable "public_hosted_zone_id" {
  description = "Public Route53 Hosted Zone ID"
  type        = string
  default     = ""
}

variable "private_hosted_zone_id" {
  description = "Private Route53 Hosted Zone ID"
  type        = string
  default     = ""
}

variable "alb_domain_name" {
  description = "Domain name for ALB (e.g., app.example.com)"
  type        = string
  default     = ""
}

variable "bastion_domain_name" {
  description = "Domain name for bastion (e.g., bastion.example.com)"
  type        = string
  default     = ""
}

variable "rds_domain_name" {
  description = "Domain name for RDS (e.g., db.internal)"
  type        = string
  default     = ""
}

variable "elasticache_domain_name" {
  description = "Domain name for ElastiCache (e.g., cache.internal)"
  type        = string
  default     = ""
}

# ECS Configuration
variable "ecs_task_cpu" {
  description = "ECS task CPU units"
  type        = string
  default     = "256"
}

variable "ecs_task_memory" {
  description = "ECS task memory in MB"
  type        = string
  default     = "512"
}

variable "ecs_container_name" {
  description = "ECS container name"
  type        = string
  default     = "api"
}

variable "ecs_container_image" {
  description = "ECS container image"
  type        = string
  default     = "nginx:latest"
}

variable "ecs_container_port" {
  description = "ECS container port"
  type        = number
  default     = 8080
}

variable "ecs_environment_variables" {
  description = "Environment variables for ECS container"
  type = list(object({
    name  = string
    value = string
  }))
  default = []
}

variable "ecs_health_check_command" {
  description = "Health check command for ECS container"
  type        = string
  default     = ""
}

variable "ecs_desired_count" {
  description = "Desired number of ECS tasks"
  type        = number
  default     = 2
}

variable "ecs_log_retention_days" {
  description = "CloudWatch log retention for ECS in days"
  type        = number
  default     = 7
}

variable "ecs_enable_container_insights" {
  description = "Enable Container Insights for ECS"
  type        = bool
  default     = true
}

# API Target Group Configuration
variable "api_path_pattern" {
  description = "Path pattern for API routing (e.g., /api/*)"
  type        = string
  default     = "/api/*"
}

variable "api_health_check_path" {
  description = "Health check path for API"
  type        = string
  default     = "/api/health"
}

variable "api_health_check_healthy_threshold" {
  description = "API health check healthy threshold"
  type        = number
  default     = 2
}

variable "api_health_check_unhealthy_threshold" {
  description = "API health check unhealthy threshold"
  type        = number
  default     = 2
}

variable "api_health_check_timeout" {
  description = "API health check timeout"
  type        = number
  default     = 5
}

variable "api_health_check_interval" {
  description = "API health check interval"
  type        = number
  default     = 30
}
