terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

module "dr_bucket" {
  source      = "./modules/dr_s3"
  region      = var.dr_region
  bucket_name = "acme-prod-dr-backups-12345"
}
