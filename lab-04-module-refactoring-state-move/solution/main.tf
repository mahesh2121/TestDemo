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

module "logs_bucket" {
  source      = "./modules/s3_bucket"
  bucket_name = var.bucket_name
}

# SOLUTION: Declaratively move state from root resource to child module
moved {
  from = aws_s3_bucket.app_logs
  to   = module.logs_bucket.aws_s3_bucket.this
}
