# ISSUE: Provider block inside a child module breaks module count/for_each
# and causes errors when the module block is removed!
provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name
}
