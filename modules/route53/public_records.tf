# Public DNS Records (accessible from internet)

# ALB DNS record (ALIAS)
resource "aws_route53_record" "alb" {
  count   = var.alb_domain_name != "" && var.public_hosted_zone_id != "" ? 1 : 0
  zone_id = data.aws_route53_zone.public[0].zone_id
  name    = var.alb_domain_name
  type    = "A"

  alias {
    name                   = var.alb_dns_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}

# Bastion DNS record (A)
resource "aws_route53_record" "bastion" {
  count   = var.bastion_domain_name != "" && var.public_hosted_zone_id != "" ? 1 : 0
  zone_id = data.aws_route53_zone.public[0].zone_id
  name    = var.bastion_domain_name
  type    = "A"
  ttl     = 300
  records = [var.bastion_public_ip]
}
