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
