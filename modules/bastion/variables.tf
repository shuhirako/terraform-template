variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs (bastion will be placed in the first one)"
  type        = list(string)
}

variable "ssh_prefix_list_id" {
  description = "ID of the managed prefix list for SSH access"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for bastion"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "EC2 Key Pair name"
  type        = string
  default     = ""
}

variable "enable_eip" {
  description = "Enable Elastic IP for bastion"
  type        = bool
  default     = true
}
