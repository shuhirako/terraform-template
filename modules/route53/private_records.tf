# Private DNS Records (VPC internal only)

# RDS DNS record (CNAME)
resource "aws_route53_record" "rds" {
  count   = var.rds_domain_name != "" && var.private_hosted_zone_id != "" ? 1 : 0
  zone_id = data.aws_route53_zone.private[0].zone_id
  name    = var.rds_domain_name
  type    = "CNAME"
  ttl     = 300
  records = [var.rds_endpoint]
}

# ElastiCache DNS record (CNAME)
resource "aws_route53_record" "elasticache" {
  count   = var.elasticache_domain_name != "" && var.private_hosted_zone_id != "" ? 1 : 0
  zone_id = data.aws_route53_zone.private[0].zone_id
  name    = var.elasticache_domain_name
  type    = "CNAME"
  ttl     = 300
  records = [var.elasticache_endpoint]
}
