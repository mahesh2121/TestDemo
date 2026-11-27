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

module "ecs_service" {
  source              = "./modules/ecs_service"
  cluster_arn         = var.cluster_arn
  task_definition_arn = var.task_definition_arn
}
