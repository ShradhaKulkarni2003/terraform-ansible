variable "ami_id" {}
variable "instance_type" {}
variable "name" {}

variable "subnet_id" {
  description = "Subnet ID for the EC2 instance"
  type        = string
}

variable "security_group_ids" {
  type = list(string)
  default = []
}

variable "key_name" {
  description = "SSH key name to connect to EC2"
  type        = string
}

variable "associate_public_ip" {
  description = "Whether to associate a public IP"
  type        = bool
  default     = false
}

variable "root_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 8
}
