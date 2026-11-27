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

module "app_tg" {
  source   = "./modules/target_group"
  vpc_id   = var.vpc_id
  app_port = var.app_port
}
