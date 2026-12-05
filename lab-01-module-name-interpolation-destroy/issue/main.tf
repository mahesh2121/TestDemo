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

# Step 1: Apply with source = "./modules/sg_v1" (creates "prod-app-001-sg")
# Step 2: Switch to source = "./modules/sg_v2" -> Terraform plans DESTROY & RECREATE
#         because aws_security_group.name is ForceNew!
module "app_sg" {
  # Originally: source = "./modules/sg_v1"
  source = "./modules/sg_v2"

  env      = var.env
  app_name = var.app_name
  suffix   = var.suffix
}
