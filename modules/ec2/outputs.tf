output "instance_ids" {
  description = "List of IDs of the instances"
  value       = aws_instance.web[*].id
}

output "instance_private_ips" {
  description = "List of private IP addresses of the instances"
  value       = aws_instance.web[*].private_ip
}

output "security_group_id" {
  description = "ID of the EC2 security group"
  value       = aws_security_group.web.id
}
