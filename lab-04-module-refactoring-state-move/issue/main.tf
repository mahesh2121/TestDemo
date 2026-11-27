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

# ISSUE: Previously this was `resource "aws_s3_bucket" "app_logs"` in root.
# Moving it into module.logs_bucket without a `moved` block plans DESTROY + CREATE.
module "logs_bucket" {
  source      = "./modules/s3_bucket"
  bucket_name = var.bucket_name
}
