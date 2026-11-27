terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "acme-prod-tfstate"
    key            = "prod/app/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "acme-prod-tfstate-locks"
  }
}

provider "aws" {
  region = var.aws_region
}

# Read VPC ID from SSM instead of coupling to network state
data "aws_ssm_parameter" "vpc_id" {
  name = "/prod/network/vpc_id"
}

module "app" {
  source = "../modules/app"
  vpc_id = data.aws_ssm_parameter.vpc_id.value
}
