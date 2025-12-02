# Hosted Zone Configuration
variable "public_hosted_zone_id" {
  description = "Public Route53 Hosted Zone ID (for ALB, Bastion). Leave empty to skip public records."
  type        = string
  default     = ""
}

variable "private_hosted_zone_id" {
  description = "Private Route53 Hosted Zone ID (for RDS, ElastiCache). Leave empty to skip private records."
  type        = string
  default     = ""
}

# Public DNS Records Configuration
variable "alb_domain_name" {
  description = "Domain name for ALB (e.g., app.example.com). Leave empty to skip."
  type        = string
  default     = ""
}

variable "alb_dns_name" {
  description = "ALB DNS name"
  type        = string
  default     = ""
}

variable "alb_zone_id" {
  description = "ALB hosted zone ID"
  type        = string
  default     = ""
}

variable "bastion_domain_name" {
  description = "Domain name for bastion (e.g., bastion.example.com). Leave empty to skip."
  type        = string
  default     = ""
}

variable "bastion_public_ip" {
  description = "Bastion public IP address"
  type        = string
  default     = ""
}

# Private DNS Records Configuration
variable "rds_domain_name" {
  description = "Domain name for RDS (e.g., db.internal). Leave empty to skip."
  type        = string
  default     = ""
}

variable "rds_endpoint" {
  description = "RDS endpoint"
  type        = string
  default     = ""
}

variable "elasticache_domain_name" {
  description = "Domain name for ElastiCache (e.g., cache.internal). Leave empty to skip."
  type        = string
  default     = ""
}

variable "elasticache_endpoint" {
  description = "ElastiCache endpoint"
  type        = string
  default     = ""
}
