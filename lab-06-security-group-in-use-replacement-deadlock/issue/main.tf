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

module "web_sg" {
  source      = "./modules/sg"
  vpc_id      = var.vpc_id
  description = var.sg_description
}
