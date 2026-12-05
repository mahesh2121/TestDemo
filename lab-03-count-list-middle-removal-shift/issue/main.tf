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

# Step 1: Apply with ./modules/iam_users and iam_users = ["alice", "bob", "charlie"]
# Step 2: Change iam_users to ["alice", "charlie"] -> "charlie" shifts [2]->[1] and gets destroyed/mutated!
# Step 3: Switch source to "../solution/modules/iam_users_foreach" -> only "bob" is destroyed, "alice" & "charlie" moved safely!
module "iam_users" {
  source = "./modules/iam_users"
  # source = "../solution/modules/iam_users_foreach"
  users  = var.iam_users
}
