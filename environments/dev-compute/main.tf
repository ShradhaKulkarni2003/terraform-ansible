provider "aws" {
  region = "us-east-1"
}

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      # version = "~> 6.0"
      version = ">= 5.0"
    }
  }
}

# 1️⃣ Create VPC (2 public + 2 private + NAT)
module "vpc" {
  source = "../../modules/vpc"

  name     = "dev"
  vpc_cidr = var.vpc_cidr

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs

  availability_zones = ["us-east-1a", "us-east-1b"]
}

# 2️⃣ Security Group
module "security_group" {
  source   = "../../modules/security-group"
  name     = "dev-sg"
  vpc_id   = module.vpc.vpc_id
  ssh_cidr = "0.0.0.0/0"
}

# 3️⃣ Upload SSH public key
resource "aws_key_pair" "mykey" {
  key_name   = "mykey"
  # public_key = file("C:/Users/NTS-ShradhaKulkarni/.ssh/mykey.pub")
  public_key = file("~/.ssh/mykey.pub")

}

# 4️⃣ Public EC2 (Bastion / Web)
module "public_ec2" {
  source = "../../modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  name          = "dev-public-ec2"

  subnet_id = module.vpc.public_subnet_ids[0]

  security_group_ids = [module.security_group.sg_id]
  key_name           = aws_key_pair.mykey.key_name

  associate_public_ip = true

   root_volume_size    = 20
}

# 5️⃣ Private EC2 (App / DB)
module "private_ec2" {
  source = "../../modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  name          = "dev-private-ec2"

  subnet_id = module.vpc.private_subnet_ids[0]

  security_group_ids = [module.security_group.sg_id]
  key_name           = aws_key_pair.mykey.key_name

  associate_public_ip = false

    root_volume_size    = 30

}
