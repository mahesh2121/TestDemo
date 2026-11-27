terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "acme-prod-tfstate"
    key            = "prod/network/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "acme-prod-tfstate-locks"
  }
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "../modules/network"
}

# Publish VPC ID to SSM Parameter Store for decoupled downstream consumption
resource "aws_ssm_parameter" "vpc_id" {
  name  = "/prod/network/vpc_id"
  type  = "String"
  value = module.network.vpc_id
}
