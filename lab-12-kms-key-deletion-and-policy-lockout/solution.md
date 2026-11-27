# Solution: Include Root Account Delegation + `prevent_destroy` + 30-Day Window

## Production-Safe Solution (Implemented in `solution/`)
1. Always include a `Enable IAM User Permissions` statement granting `kms:*` to `arn:aws:iam::${data.aws_caller_identity.current.account_id}:root`.
2. Set `deletion_window_in_days = 30` and `enable_key_rotation = true`.
3. Add `lifecycle { prevent_destroy = true }`.
