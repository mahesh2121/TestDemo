# Lab 10: `aws_iam_policy_attachment` Detaches Policies from Unrelated Production Roles

## Real-World Production Scenario
Team A creates a module that attaches `arn:aws:iam::aws:policy/ReadOnlyAccess` (or `AmazonSSMManagedInstanceCore`) to their role using `aws_iam_policy_attachment`.
**Trap:** `aws_iam_policy_attachment` is **account-wide exclusive** for that `policy_arn`!
When Team A runs `terraform apply`, Terraform **detaches that managed policy from EVERY other IAM role, user, and group in the entire AWS account** (breaking Team B's EC2 SSM access and CI/CD roles)!

## Impact in Production
- Account-wide permission outage across unrelated services and teams.
