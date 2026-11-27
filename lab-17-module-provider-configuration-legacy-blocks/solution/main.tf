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
  region = var.primary_region
}

provider "aws" {
  alias  = "dr"
  region = var.dr_region
}

# SOLUTION: Pass aliased provider explicitly from root
module "dr_bucket" {
  source      = "./modules/dr_s3"
  bucket_name = "acme-prod-dr-backups-12345"

  providers = {
    aws = aws.dr
  }
}
