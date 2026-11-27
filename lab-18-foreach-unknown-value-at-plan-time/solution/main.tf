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
  for_each   = var.subnet_cidrs
  vpc_id     = aws_vpc.this.id
  cidr_block = each.value
}

resource "aws_route_table" "this" {
  vpc_id = aws_vpc.this.id
}

# SOLUTION: Map keys ("private-a", "private-b") are static & known at plan time!
module "rt_assoc" {
  source         = "./modules/rt_assoc"
  route_table_id = aws_route_table.this.id
  subnet_ids_map = { for k, s in aws_subnet.private : k => s.id }
}
