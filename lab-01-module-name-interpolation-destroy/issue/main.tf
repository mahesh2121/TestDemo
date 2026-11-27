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

# ISSUE: Upgrading from ./modules/rds_v1 to ./modules/rds_v2 changes the
# interpolated `identifier` from "prod-orders-db" to "acme-orders-prod-rds",
# forcing Terraform to DESTROY and RECREATE the production RDS database!
module "orders_db" {
  # Originally: source = "./modules/rds_v1"
  source = "./modules/rds_v2"

  org         = var.org
  env         = var.env
  app_name    = var.app_name
  db_password = var.db_password
}
