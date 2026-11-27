# Lab 11: IAM Role `managed_policy_arns` vs `aws_iam_role_policy_attachment` Conflict

## Real-World Production Scenario
An IAM module sets `managed_policy_arns = ["arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"]` directly inside `aws_iam_role`.
A consumer attaches an extra policy using `aws_iam_role_policy_attachment`.
On every `terraform apply`, `aws_iam_role.managed_policy_arns` **detaches** the consumer's policy, and then `aws_iam_role_policy_attachment` re-attaches it — causing intermittent `AccessDenied` errors in production! (Note: `managed_policy_arns` is also deprecated in AWS Provider v5+.)

## Impact in Production
- Flapping IAM permissions during every CI/CD run.
