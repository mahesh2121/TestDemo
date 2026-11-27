terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# ISSUE: No ignore_tags for kubernetes.io/* and default_tags conflicts with module tags
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = "prod"
      ManagedBy   = "Terraform"
    }
  }
}

module "app_vpc" {
  source = "./modules/vpc"
}
