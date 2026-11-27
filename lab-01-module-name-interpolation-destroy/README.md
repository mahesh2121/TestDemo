# Lab 01: Module Upgrade (Version A -> Version B) Name Interpolation Causes Resource Destroy

## Real-World Production Scenario
Platform teams frequently publish internal Terraform modules (e.g., `terraform-aws-rds`, `terraform-aws-s3`, `terraform-aws-sg`).
In **Version A (v1.0.0)**, the module constructed resource names using:
```hcl
"${var.environment}-${var.service_name}-db"
```
In **Version B (v2.0.0)**, the platform team "standardized" naming conventions across the company to:
```hcl
"${var.org}-${var.service_name}-${var.environment}-rds"
```
When application teams upgrade the module from `v1` to `v2`, Terraform sees a change in `identifier` (for RDS), `bucket` (for S3), or `name` (for Security Group / IAM Role). Because these attributes are **ForceNew** in AWS, `terraform plan` schedules **destroy and recreate** of production stateful resources!

## Impact in Production
- **Data loss** if an RDS database or S3 bucket is destroyed and recreated.
- **Downtime** if a Security Group or IAM Role is replaced while attached to running workloads.
- **Failed apply** (`DependencyViolation` or `BucketNotEmpty`) leaving state partially applied.

## How to Reproduce (See `issue/`)
1. `issue/modules/rds_v1/` represents Version A (`${var.env}-${var.app_name}-db`).
2. `issue/modules/rds_v2/` represents Version B (`${var.org}-${var.app_name}-${var.env}-rds`).
3. Switching `source = "./modules/rds_v1"` to `source = "./modules/rds_v2"` in `issue/main.tf` produces:
```text
# module.orders_db.aws_db_instance.this must be replaced
-/+ resource "aws_db_instance" "this" {
      ~ identifier = "prod-orders-db" -> "acme-orders-prod-rds" # forces replacement
    }
```

## Files in This Lab
- `issue/` — Demonstrates the breaking v1 -> v2 module upgrade.
- `solution/` — Production-safe v2 module with backward-compatible naming override + `lifecycle` safeguards.
- `solution.md` — Step-by-step remediation and module authoring best practices.
