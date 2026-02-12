provider "aws" {
  region = "us-east-1"
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

module "s3" {
  source = "../../modules/s3_bucket"

  bucket_name = var.s3_bucket_name
  environment = "dev"

  tags = {
    Project = "Terraform-AWS"
    Owner   = "Shradha"
    Team    = "DevOps"
  }
}
