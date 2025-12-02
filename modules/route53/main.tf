# Data source to get the existing public hosted zone
data "aws_route53_zone" "public" {
  count   = var.public_hosted_zone_id != "" ? 1 : 0
  zone_id = var.public_hosted_zone_id
}

# Data source to get the existing private hosted zone
data "aws_route53_zone" "private" {
  count   = var.private_hosted_zone_id != "" ? 1 : 0
  zone_id = var.private_hosted_zone_id
}
