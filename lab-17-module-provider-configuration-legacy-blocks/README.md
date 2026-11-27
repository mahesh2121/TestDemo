# Lab 17: `provider "aws" {}` Inside a Child Module Breaks `for_each` and Teardown

## Real-World Production Scenario
A multi-region DR module defines `provider "aws" { region = var.region }` directly inside the child module.
1. Consumers cannot use `for_each` or `count` on the module (`Module is incompatible with count/for_each`).
2. When someone removes the `module "dr_bucket"` block to decommission DR, Terraform **fails to destroy** the resources because the provider configuration disappeared along with the module!

## Impact in Production
- Orphaned resources that cannot be cleanly destroyed via Terraform.
- Inability to scale modules across environments/regions with `for_each`.
