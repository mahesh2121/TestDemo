# Solution: Exclusively Use Standalone `aws_iam_role_policy_attachment`

## Root Cause
Setting `managed_policy_arns` on `aws_iam_role` makes Terraform treat that list as the exclusive set of managed policies on the role.

## Production-Safe Solution (Implemented in `solution/`)
1. Remove `managed_policy_arns` from `aws_iam_role`.
2. Attach all managed policies via `aws_iam_role_policy_attachment` with `for_each = toset(var.managed_policy_arns)`.
