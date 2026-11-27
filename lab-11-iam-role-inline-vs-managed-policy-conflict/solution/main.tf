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

module "worker_role" {
  source    = "./modules/role"
  role_name = "prod-worker-role"
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
  ]
}

# Safe: No conflict because module uses standalone aws_iam_role_policy_attachment
resource "aws_iam_role_policy_attachment" "s3_read" {
  role       = module.worker_role.role_name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}
