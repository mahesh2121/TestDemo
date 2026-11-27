# Lab 06: Security Group Replacement Deadlock (`DependencyViolation`)

## Real-World Production Scenario
An `aws_security_group` created by a module is attached to a running EC2 instance, ALB, or RDS database.
Someone updates the Security Group `description` or `name` (both are **ForceNew** attributes in AWS).
By default, Terraform tries to **destroy the old Security Group first**, then create the new one. AWS rejects the deletion with:
```text
Error: deleting Security Group (sg-0abc123): DependencyViolation: resource sg-0abc123 has a dependent object
```
The `terraform apply` hangs for minutes retrying and then fails, blocking all production deployments!

## Impact in Production
- Stuck CI/CD pipelines and broken infrastructure updates.
- If `name` is fixed, even `create_before_destroy = true` fails with `InvalidGroup.Duplicate` because AWS doesn't allow two Security Groups with the same `name` in a VPC.
