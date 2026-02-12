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

module "sns" {
  source = "../../modules/sns"

  topic_name   = var.topic_name
  environment  = "dev"
  email_subscriptions = var.email_subscriptions

  tags = {
    Project = "Terraform-AWS"
    Owner   = "Shradha"
    Team    = "DevOps"
  }
}
