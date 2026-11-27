# ISSUE: No remote backend, no locking, and VPC + App tightly coupled in one state!
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "monolith_network" {
  source = "./modules/network"
}

module "monolith_app" {
  source = "./modules/app"
  vpc_id = module.monolith_network.vpc_id
}
