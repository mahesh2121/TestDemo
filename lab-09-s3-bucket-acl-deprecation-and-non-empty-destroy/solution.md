# Solution: Use `BucketOwnerEnforced` (No ACLs) + `aws_s3_bucket_public_access_block`

## Root Cause
AWS recommends disabling S3 ACLs and using IAM / Bucket Policies instead. If ACLs are genuinely required (e.g., CloudFront legacy logs), `aws_s3_bucket_ownership_controls` must be set to `BucketOwnerPreferred` or `ObjectWriter` BEFORE `aws_s3_bucket_acl`.

## Production-Safe Solution (Implemented in `solution/`)
1. Remove `aws_s3_bucket_acl` entirely (AWS best practice).
2. Explicitly configure `aws_s3_bucket_ownership_controls` with `object_ownership = "BucketOwnerEnforced"`.
3. Attach `aws_s3_bucket_public_access_block` to block all public access.

## Full Solution Module Reference
- `solution/modules/s3/main.tf` — Production-safe module resource implementation
- `solution/modules/s3/variables.tf` — Module input variables
- `solution/modules/s3/outputs.tf` — Module outputs
- `solution/modules/s3/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
