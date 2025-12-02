output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "bastion_public_ip" {
  description = "Public IP of the bastion server"
  value       = module.bastion.eip != null ? module.bastion.eip : module.bastion.public_ip
}

output "bastion_instance_id" {
  description = "Instance ID of the bastion server"
  value       = module.bastion.instance_id
}

output "alb_dns_name" {
  description = "The DNS name of the load balancer"
  value       = module.alb.alb_dns_name
}

output "web_instance_ids" {
  description = "List of IDs of the web instances"
  value       = module.ec2.instance_ids
}

output "web_instance_private_ips" {
  description = "List of private IP addresses of the web instances"
  value       = module.ec2.instance_private_ips
}

output "rds_endpoint" {
  description = "RDS instance endpoint"
  value       = module.rds.rds_endpoint
  sensitive   = true
}

output "elasticache_endpoint" {
  description = "ElastiCache cluster endpoint"
  value       = module.elasticache.elasticache_endpoint
  sensitive   = true
}

output "database_password" {
  description = "Database password"
  value       = module.rds.database_password
  sensitive   = true
}
