# AWS Terraform Production Module Issues & Solutions (Labs 01–20)

A hands-on collection of **20 real-world AWS Terraform production incidents** involving modules, state management, lifecycle traps, naming interpolation upgrades, networking, IAM, RDS, S3, KMS, ALB, and ECS.

Each lab folder contains:
- `README.md` — The real-world production incident, root cause, and failure/plan behavior.
- `solution.md` — Step-by-step production-safe remediation and best practices.
- `issue/` — Reproducible Terraform + module code demonstrating the problem.
- `solution/` — Production-safe Terraform + module code implementing the fix.

## Lab Index

| Lab | Directory | Production Issue | Key Solution |
| --- | --- | --- | --- |
| 01 | [`lab-01-module-name-interpolation-destroy`](./lab-01-module-name-interpolation-destroy) | Module v1 (`prod-app-001-sg`) -> v2 (`prod-orders-001-sg`) name interpolation forces Security Group destroy/recreate | `name_override` backward compatibility + `create_before_destroy` |
| 02 | [`lab-02-count-to-foreach-resource-destroy`](./lab-02-count-to-foreach-resource-destroy) | Refactoring module `count` -> `for_each` destroys all resources | Declarative `moved` blocks (`[0]` -> `["key"]`) |
| 03 | [`lab-03-count-list-middle-removal-shift`](./lab-03-count-list-middle-removal-shift) | Removing middle list item in `count` module shifts & destroys healthy resources | Migrate to `for_each` with stable keys + `moved` blocks |
| 04 | [`lab-04-module-refactoring-state-move`](./lab-04-module-refactoring-state-move) | Moving root resources into a child module destroys production infra | Root `moved` block into `module.<name>.<resource>` |
| 05 | [`lab-05-security-group-inline-vs-standalone-rules`](./lab-05-security-group-inline-vs-standalone-rules) | Inline SG rules wipe out standalone rules on every apply | Standalone `aws_vpc_security_group_ingress_rule` only |
| 06 | [`lab-06-security-group-in-use-replacement-deadlock`](./lab-06-security-group-in-use-replacement-deadlock) | Changing ForceNew SG attribute fails with `DependencyViolation` | `name_prefix` + `create_before_destroy = true` |
| 07 | [`lab-07-rds-snapshot-identifier-drift-replace`](./lab-07-rds-snapshot-identifier-drift-replace) | RDS `snapshot_identifier` & minor version auto-upgrade drift | `prevent_destroy`, `deletion_protection`, `ignore_changes` |
| 08 | [`lab-08-ec2-asg-ami-lookup-forced-recreate`](./lab-08-ec2-asg-ami-lookup-forced-recreate) | `data.aws_ami` (`most_recent = true`) unexpectedly replaces EC2 | Explicit pinned `ami_id` + `ignore_changes = [ami]` |
| 09 | [`lab-09-s3-bucket-acl-deprecation-and-non-empty-destroy`](./lab-09-s3-bucket-acl-deprecation-and-non-empty-destroy) | S3 `AccessControlListNotSupported` after AWS default ownership change | `BucketOwnerEnforced` + `aws_s3_bucket_public_access_block` |
| 10 | [`lab-10-iam-policy-attachment-exclusive-overwrite`](./lab-10-iam-policy-attachment-exclusive-overwrite) | `aws_iam_policy_attachment` detaches policy from all other account roles | Non-exclusive `aws_iam_role_policy_attachment` |
| 11 | [`lab-11-iam-role-inline-vs-managed-policy-conflict`](./lab-11-iam-role-inline-vs-managed-policy-conflict) | `managed_policy_arns` conflicts with `aws_iam_role_policy_attachment` | Standalone `aws_iam_role_policy_attachment` with `for_each` |
| 12 | [`lab-12-kms-key-deletion-and-policy-lockout`](./lab-12-kms-key-deletion-and-policy-lockout) | KMS key policy lockout & unprotected 7-day deletion window | Root account delegation + 30-day window + `prevent_destroy` |
| 13 | [`lab-13-vpc-subnet-az-recreation`](./lab-13-vpc-subnet-az-recreation) | Dynamic `data.aws_availability_zones` + `count` shifts & recreates subnets | Explicit static subnet map (`cidr` + `az`) with `for_each` |
| 14 | [`lab-14-route-table-inline-vs-standalone-routes`](./lab-14-route-table-inline-vs-standalone-routes) | Inline `route` block wipes out standalone VPC peering/TGW routes | Empty `aws_route_table` + standalone `aws_route` resources |
| 15 | [`lab-15-alb-target-group-name-change-downtime`](./lab-15-alb-target-group-name-change-downtime) | ALB Target Group port/protocol change fails with `ResourceInUse` | `name_prefix` (<= 6 chars) + `create_before_destroy = true` |
| 16 | [`lab-16-ecs-task-definition-autoscaling-drift`](./lab-16-ecs-task-definition-autoscaling-drift) | Terraform resets ECS `desired_count` & rolls back CI/CD `task_definition` | `lifecycle { ignore_changes = [desired_count, task_definition] }` |
| 17 | [`lab-17-module-provider-configuration-legacy-blocks`](./lab-17-module-provider-configuration-legacy-blocks) | `provider "aws" {}` inside child module breaks `for_each` & destroy | Pass aliased providers via `providers = { aws = aws.dr }` |
| 18 | [`lab-18-foreach-unknown-value-at-plan-time`](./lab-18-foreach-unknown-value-at-plan-time) | `Invalid for_each argument` when passing computed subnet IDs | Pass `map(string)` keyed by static names known at plan time |
| 19 | [`lab-19-tags-default-tags-drift-and-conflicts`](./lab-19-tags-default-tags-drift-and-conflicts) | Provider `default_tags` conflicts & EKS `kubernetes.io/*` tag drift | Provider `ignore_tags` + clean `merge()` in modules |
| 20 | [`lab-20-remote-state-locking-and-blast-radius`](./lab-20-remote-state-locking-and-blast-radius) | Monolithic unlocked state causes corruption & massive blast radius | Layered remote S3 state + locking + SSM Parameter Store handoff |
