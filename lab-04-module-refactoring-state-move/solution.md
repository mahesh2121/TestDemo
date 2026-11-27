# Solution: Declarative State Refactoring with `moved` Blocks

## Root Cause
Moving a resource into a child module changes its state address from `aws_s3_bucket.app_logs` to `module.logs_bucket.aws_s3_bucket.this`.

## Production-Safe Solution (Implemented in `solution/`)
Add a `moved` block in the root module so Terraform updates state in-place without touching AWS:

```hcl
moved {
  from = aws_s3_bucket.app_logs
  to   = module.logs_bucket.aws_s3_bucket.this
}
```

### Alternative (Pre-Terraform 1.1)
```bash
terraform state mv aws_s3_bucket.app_logs module.logs_bucket.aws_s3_bucket.this
```
Prefer `moved` blocks because they are version-controlled, peer-reviewed in PRs, and automatically applied across dev/staging/prod pipelines.

## Full Solution Module Reference
- `solution/modules/s3_bucket/main.tf` — Production-safe module resource implementation
- `solution/modules/s3_bucket/variables.tf` — Module input variables
- `solution/modules/s3_bucket/outputs.tf` — Module outputs
- `solution/modules/s3_bucket/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
