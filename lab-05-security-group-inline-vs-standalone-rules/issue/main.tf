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

module "app_sg" {
  source = "./modules/sg"
  vpc_id = var.vpc_id
}

# ISSUE: Standalone rule conflicts with inline `ingress` inside module.app_sg!
resource "aws_vpc_security_group_ingress_rule" "extra_port" {
  security_group_id = module.app_sg.security_group_id
  cidr_ipv4         = "10.0.0.0/8"
  from_port         = 8443
  to_port           = 8443
  ip_protocol       = "tcp"
}
