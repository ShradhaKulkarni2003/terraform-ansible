variable "name" {
  description = "Name of the security group"
}

variable "vpc_id" {
  description = "VPC ID where the SG will be created"
}

variable "ssh_cidr" {
  description = "Allowed CIDR for SSH access"
  default     = "0.0.0.0/0"
}
