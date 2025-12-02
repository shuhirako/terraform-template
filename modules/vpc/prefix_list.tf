# Managed Prefix List for SSH Access
resource "aws_ec2_managed_prefix_list" "ssh_allowed" {
  name           = "${var.environment}-${var.project_name}-ssh-allowed-ips"
  address_family = "IPv4"
  max_entries    = 20

  dynamic "entry" {
    for_each = var.ssh_allowed_cidrs
    content {
      cidr        = entry.value
      description = "Allowed SSH access"
    }
  }

  tags = {
    Name = "${var.environment}-${var.project_name}-ssh-allowed-ips"
  }
}
