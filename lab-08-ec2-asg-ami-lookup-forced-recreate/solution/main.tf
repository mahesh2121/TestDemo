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

module "app_server" {
  source    = "./modules/ec2"
  subnet_id = var.subnet_id
  ami_id    = var.ami_id
}
