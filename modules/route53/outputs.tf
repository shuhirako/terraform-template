# Public Hosted Zone Outputs
output "public_zone_name" {
  description = "Name of the public hosted zone"
  value       = var.public_hosted_zone_id != "" ? data.aws_route53_zone.public[0].name : null
}

output "alb_fqdn" {
  description = "Fully qualified domain name for ALB"
  value       = var.alb_domain_name != "" && var.public_hosted_zone_id != "" ? aws_route53_record.alb[0].fqdn : null
}

output "bastion_fqdn" {
  description = "Fully qualified domain name for bastion"
  value       = var.bastion_domain_name != "" && var.public_hosted_zone_id != "" ? aws_route53_record.bastion[0].fqdn : null
}

# Private Hosted Zone Outputs
output "private_zone_name" {
  description = "Name of the private hosted zone"
  value       = var.private_hosted_zone_id != "" ? data.aws_route53_zone.private[0].name : null
}

output "rds_fqdn" {
  description = "Fully qualified domain name for RDS"
  value       = var.rds_domain_name != "" && var.private_hosted_zone_id != "" ? aws_route53_record.rds[0].fqdn : null
}

output "elasticache_fqdn" {
  description = "Fully qualified domain name for ElastiCache"
  value       = var.elasticache_domain_name != "" && var.private_hosted_zone_id != "" ? aws_route53_record.elasticache[0].fqdn : null
}
