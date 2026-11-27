terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# SOLUTION: Ignore externally managed tag prefixes (EKS, AWS Backup, etc.)
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = "prod"
      ManagedBy   = "Terraform"
    }
  }

  ignore_tags {
    key_prefixes = [
      "kubernetes.io/",
      "aws:",
    ]
  }
}

module "app_vpc" {
  source = "./modules/vpc"
  tags = {
    CostCenter = "platform"
  }
}
