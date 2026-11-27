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

resource "aws_vpc" "this" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "private" {
  count      = 2
  vpc_id     = aws_vpc.this.id
  cidr_block = cidrsubnet("10.0.0.0/16", 8, count.index)
}

resource "aws_route_table" "this" {
  vpc_id = aws_vpc.this.id
}

# ISSUE: Passing computed subnet IDs as a list into toset() fails at plan time!
module "rt_assoc" {
  source         = "./modules/rt_assoc"
  route_table_id = aws_route_table.this.id
  subnet_ids     = aws_subnet.private[*].id
}
