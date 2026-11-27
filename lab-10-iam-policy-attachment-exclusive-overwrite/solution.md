# Solution: Always Use `aws_iam_role_policy_attachment` (Non-Exclusive)

## Root Cause
`aws_iam_policy_attachment` manages the complete list of entities attached to a policy across the entire AWS account.

## Production-Safe Solution (Implemented in `solution/`)
Replace `aws_iam_policy_attachment` with:
- `aws_iam_role_policy_attachment` (for roles)
- `aws_iam_user_policy_attachment` (for users)
- `aws_iam_group_policy_attachment` (for groups)

These resources only manage the single role-to-policy binding and never touch other roles in the account.
