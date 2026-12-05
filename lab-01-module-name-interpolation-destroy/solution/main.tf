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

# Existing v1 workload upgraded safely to sg_v2 by preserving its original name
module "app_sg" {
  source = "./modules/sg_v2"

  env           = var.env
  app_name      = var.app_name
  suffix        = var.suffix
  name_override = "${var.env}-app-${var.suffix}-sg" # Preserves "prod-app-001-sg" -> 0 destroys
}

# Brand-new workload omits name_override and gets the new v2 naming standard
module "payments_sg" {
  source = "./modules/sg_v2"

  env      = var.env
  app_name = "payments"
  suffix   = var.suffix
}
