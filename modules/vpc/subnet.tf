# Public Subnets for ALB
resource "aws_subnet" "public" {
  count             = length(var.availability_zones)
  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 32 + (count.index * 4))
  availability_zone = var.availability_zones[count.index]

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.environment}-${var.project_name}-public-${local.az_suffixes[count.index]}-subnet"
    Type = "Public"
  }
}

# Protected Subnets for EC2 (with NAT Gateway access)
resource "aws_subnet" "protected" {
  count             = length(var.availability_zones)
  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 48 + (count.index * 4))
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "${var.environment}-${var.project_name}-protected-${local.az_suffixes[count.index]}-subnet"
    Type = "Protected"
  }
}

# Private Subnets for RDS (VPC-only access)
resource "aws_subnet" "private" {
  count             = length(var.availability_zones)
  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 64 + (count.index * 4))
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "${var.environment}-${var.project_name}-private-${local.az_suffixes[count.index]}-subnet"
    Type = "Private"
  }
}
