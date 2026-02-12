# variable "vpc_cidr" {
#   description = "CIDR block for VPC"
#   default     = "10.0.0.0/16"
# }

# variable "public_subnet_cidr" {
#   description = "CIDR block for public subnet"
#   default     = "10.0.1.0/24"
# }

# variable "name" {
#   description = "Naming prefix for VPC resources"
# }

variable "name" {
  description = "Naming prefix for VPC resources"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
}

variable "availability_zones" {
  description = "Availability zones for subnets"
  type        = list(string)
}
