# Solution: Preventing Resource Destruction on Module Naming Changes

## Root Cause
Changing a string interpolation formula on a **ForceNew** AWS attribute (`aws_security_group.name`, `aws_s3_bucket.bucket`, `aws_iam_role.name`) in a newer module version forces Terraform to destroy and recreate the resource.

## Why a `moved` Block Does NOT Solve This
`moved` blocks only rename a resource's **Terraform state address** (e.g., `aws_security_group.old` -> `module.app_sg.aws_security_group.this`).
Here, the state address (`module.app_sg.aws_security_group.this`) did **not** change — the physical AWS `name` attribute changed from `"prod-app-001-sg"` to `"prod-orders-001-sg"`. AWS does not allow renaming an existing Security Group, so Terraform still plans a destroy + recreate even if a `moved` block is added.

## Production-Safe Solutions

### Option 1: Backward-Compatible `name_override` in Module v2 (Recommended — Implemented in `solution/`)
Introduce an optional `name_override` variable in `sg_v2`:
```hcl
locals {
  sg_name = coalesce(
    var.name_override,
    "${var.env}-${var.app_name}-${var.suffix}-sg"
  )
}
```
- **Existing v1 workloads** pass `name_override = "prod-app-001-sg"` -> **`0 to add, 0 to change, 0 to destroy`**.
- **New workloads** omit `name_override` and automatically receive `"prod-payments-001-sg"`.

### Option 2: Zero-Downtime Replacement (If You Must Rename in AWS)
Add `lifecycle { create_before_destroy = true }` to `aws_security_group.this` (also included in `solution/modules/sg_v2/main.tf`). Terraform will create the new SG first, re-attach workloads to it, and only then delete the old SG — avoiding `DependencyViolation` deadlocks.

## Full Solution Module Reference
- `solution/modules/sg_v2/main.tf` — Production-safe v2 Security Group module with `name_override` + `create_before_destroy`
- `solution/modules/sg_v2/variables.tf` — Module input variables including optional `name_override`
- `solution/modules/sg_v2/outputs.tf` — Module outputs (`security_group_id`, `security_group_name`)
- `solution/modules/sg_v2/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring both upgraded v1 and brand-new v2 workloads
