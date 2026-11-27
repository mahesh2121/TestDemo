# Solution: Preventing Resource Destruction on Module Naming Changes

## Root Cause
Hardcoding a new string interpolation formula into a **ForceNew** resource attribute (`identifier`, `name`, `bucket`) in a newer module version breaks backward compatibility for every existing consumer.

## Production-Safe Solutions

### 1. Backward-Compatible Module Design (Recommended — Implemented in `solution/`)
In Module v2, introduce an optional `name_override` (or `legacy_naming = true`) input variable so existing workloads keep their original AWS resource name while **new** workloads adopt the v2 naming standard:

```hcl
locals {
  db_identifier = coalesce(
    var.identifier_override,
    "${var.org}-${var.app_name}-${var.env}-rds"
  )
}
```
Existing consumers upgrading from v1 -> v2 pass:
```hcl
identifier_override = "prod-orders-db"
```
Result: **`No changes. Your infrastructure matches the configuration.`**

### 2. Add `lifecycle { prevent_destroy = true }` on Stateful Resources
Always protect stateful resources (RDS, S3, KMS, DynamoDB) inside modules so a naming refactor fails fast at plan time instead of deleting production data:
```hcl
lifecycle {
  prevent_destroy = true
}
```

### 3. If You Must Rename a Resource in Production
- **Stateless resources (SG, Target Group, IAM Role):** Use `name_prefix` + `lifecycle { create_before_destroy = true }`.
- **Stateful resources (RDS):** Take a manual snapshot, create the new v2 RDS instance from the snapshot (blue/green), cut over application DNS/endpoints, then decommission the old instance. Never let Terraform perform an in-place ForceNew replacement on a production database.

## Verification
After applying the `solution/` pattern:
1. Run `terraform plan`.
2. Confirm `0 to add, 0 to change, 0 to destroy` for existing v1 workloads.
3. New workloads omit `identifier_override` and automatically get the v2 naming convention.

## Full Solution Module Reference
- `solution/modules/rds_v2/main.tf` — Production-safe module resource implementation
- `solution/modules/rds_v2/variables.tf` — Module input variables
- `solution/modules/rds_v2/outputs.tf` — Module outputs
- `solution/modules/rds_v2/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
