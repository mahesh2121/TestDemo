# Solution: Include Root Account Delegation + `prevent_destroy` + 30-Day Window

## Production-Safe Solution (Implemented in `solution/`)
1. Always include a `Enable IAM User Permissions` statement granting `kms:*` to `arn:aws:iam::${data.aws_caller_identity.current.account_id}:root`.
2. Set `deletion_window_in_days = 30` and `enable_key_rotation = true`.
3. Add `lifecycle { prevent_destroy = true }`.

## Full Solution Module Reference
- `solution/modules/kms/main.tf` — Production-safe module resource implementation
- `solution/modules/kms/variables.tf` — Module input variables
- `solution/modules/kms/outputs.tf` — Module outputs
- `solution/modules/kms/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
