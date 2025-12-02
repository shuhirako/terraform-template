# Locals for AZ suffix generation
locals {
  # Generate AZ suffixes from availability zone names
  # e.g., "ap-northeast-1a" -> "an1a"
  az_suffixes = [
    for az in var.availability_zones :
    format("%s%s%s",
      substr(split("-", az)[0], 0, 1),                    # First letter of region (a, u, e, etc.)
      substr(split("-", az)[1], 0, 1),                    # First letter of direction (p, s, e, w, c)
      replace(substr(az, length(az) - 2, 2), "-", "")    # Last 2 chars (1a, 1c, etc.)
    )
  ]

  # Generate region suffix (e.g., "ap-northeast-1" -> "an1")
  region_suffix = format("%s%s%s",
    substr(split("-", var.availability_zones[0])[0], 0, 1),
    substr(split("-", var.availability_zones[0])[1], 0, 1),
    substr(split("-", var.availability_zones[0])[2], 0, 1)
  )
}

# VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${var.environment}-${var.project_name}-vpc"
  }
}
