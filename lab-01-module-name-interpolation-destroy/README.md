# Lab 01: Module Upgrade (Version A -> Version B) Name Interpolation Causes Resource Destroy

## Real-World Production Scenario
Platform teams frequently publish internal Terraform modules (e.g., `terraform-aws-sg`, `terraform-aws-s3`, `terraform-aws-iam`).
In **Version A (`sg_v1`)**, the Security Group module constructed the AWS resource name using:
```hcl
"${var.env}-app-${var.suffix}-sg" # e.g., "prod-app-001-sg"
```
In **Version B (`sg_v2`)**, the platform team standardized naming conventions to include the application name:
```hcl
"${var.env}-${var.app_name}-${var.suffix}-sg" # e.g., "prod-orders-001-sg"
```
Because `aws_security_group.name` is **immutable (ForceNew)** in AWS, upgrading the module from `sg_v1` to `sg_v2` forces Terraform to **DESTROY and RECREATE** the Security Group!

## Impact in Production
- **Downtime** or **`DependencyViolation` apply failure** if the Security Group is attached to running EC2, ALB, ECS, or RDS resources.
- **Broken cross-SG references** if other Security Groups reference the old SG ID.

## How to Reproduce (See `issue/`)
1. First apply with `source = "./modules/sg_v1"` in `issue/main.tf` (creates `prod-app-001-sg`).
2. Switch to `source = "./modules/sg_v2"` and pass `app_name = var.app_name`.
3. Run `terraform plan -var-file="terraform.tfvars.example"`:
```text
# module.app_sg.aws_security_group.this must be replaced
-/+ resource "aws_security_group" "this" {
      ~ id   = "sg-0123456789abcdef0" -> (known after apply)
      ~ name = "prod-app-001-sg" -> "prod-orders-001-sg" # forces replacement
    }

Plan: 1 to add, 0 to change, 1 to destroy.
```

## Files in This Lab
- `issue/` — Demonstrates the breaking `sg_v1` -> `sg_v2` module upgrade that triggers `1 to add, 1 to destroy`.
- `solution/` — Production-safe `sg_v2` module with backward-compatible `name_override` + `create_before_destroy` lifecycle safeguard.
- `solution.md` — Root cause, why `moved` blocks do NOT fix this, and production-safe remediation.
