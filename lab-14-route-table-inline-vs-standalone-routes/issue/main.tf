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

module "routing" {
  source         = "./modules/routing"
  vpc_id         = var.vpc_id
  nat_gateway_id = var.nat_gateway_id
}

# ISSUE: Gets wiped out on every apply by the inline `route` block in module.routing!
resource "aws_route" "peering" {
  route_table_id            = module.routing.route_table_id
  destination_cidr_block    = "10.20.0.0/16"
  vpc_peering_connection_id = var.peering_connection_id
}
