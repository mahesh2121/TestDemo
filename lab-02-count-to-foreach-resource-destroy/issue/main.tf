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

# Step 1: Apply with source = "./modules/sqs_v1_count" (creates [0] and [1])
# Step 2: Switch to source = "./modules/sqs_v2_foreach" -> plans DESTROY + CREATE (2 to destroy, 2 to add)
# Step 3: Switch to source = "../solution/modules/sqs_v2_foreach" -> 0 destroys (2 moved!)
module "queues" {
  source      = "./modules/sqs_v1_count"
  # source    = "./modules/sqs_v2_foreach"
  # source    = "../solution/modules/sqs_v2_foreach"
  queue_names = var.queue_names
}
