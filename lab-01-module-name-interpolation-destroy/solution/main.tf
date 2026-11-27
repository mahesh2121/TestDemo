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

# Existing v1 workload upgraded safely to v2 by preserving its original identifier
module "orders_db" {
  source = "./modules/rds_v2"

  org                 = var.org
  env                 = var.env
  app_name            = var.app_name
  identifier_override = "${var.env}-${var.app_name}-db" # Preserves v1 name -> 0 destroys
  db_password         = var.db_password
}

# Brand-new workload omits identifier_override and gets the new v2 naming standard
module "payments_db" {
  source = "./modules/rds_v2"

  org         = var.org
  env         = var.env
  app_name    = "payments"
  db_password = var.db_password
}
