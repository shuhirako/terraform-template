# Get latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Security Group for Bastion
resource "aws_security_group" "bastion" {
  name_prefix = "${var.environment}-${var.project_name}-bastion-sg-"
  vpc_id      = var.vpc_id

  ingress {
    description     = "SSH from allowed IPs"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list_ids = [var.ssh_prefix_list_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.environment}-${var.project_name}-bastion-sg"
  }
}

# Bastion Instance
resource "aws_instance" "bastion" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  key_name                    = var.key_pair_name != "" ? var.key_pair_name : null
  vpc_security_group_ids      = [aws_security_group.bastion.id]
  subnet_id                   = var.public_subnet_ids[0]
  associate_public_ip_address = true

  tags = {
    Name = "${var.environment}-${var.project_name}-bastion"
  }
}

# Elastic IP for Bastion (optional but recommended)
resource "aws_eip" "bastion" {
  count    = var.enable_eip ? 1 : 0
  instance = aws_instance.bastion.id
  domain   = "vpc"

  tags = {
    Name = "${var.environment}-${var.project_name}-bastion-eip"
  }
}
