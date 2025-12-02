output "security_group_id" {
  description = "ID of the bastion security group"
  value       = aws_security_group.bastion.id
}

output "instance_id" {
  description = "ID of the bastion instance"
  value       = aws_instance.bastion.id
}

output "public_ip" {
  description = "Public IP of the bastion instance"
  value       = aws_instance.bastion.public_ip
}

output "eip" {
  description = "Elastic IP of the bastion instance (if enabled)"
  value       = var.enable_eip ? aws_eip.bastion[0].public_ip : null
}
