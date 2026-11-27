# Solution: Pin AMI IDs or Ignore AMI Changes on Stateful EC2 Instances

## Root Cause
`most_recent = true` makes the AMI ID non-deterministic over time. Changing `ami` on `aws_instance` is ForceNew.

## Production-Safe Solution (Implemented in `solution/`)
1. Accept an explicit pinned `ami_id` variable (recommended for immutable infrastructure & controlled rollouts), OR
2. If using `data.aws_ami` for initial provisioning, add `lifecycle { ignore_changes = [ami] }` on `aws_instance` so routine tag/SG updates never trigger an unplanned instance replacement.

## Full Solution Module Reference
- `solution/modules/ec2/main.tf` — Production-safe module resource implementation
- `solution/modules/ec2/variables.tf` — Module input variables
- `solution/modules/ec2/outputs.tf` — Module outputs
- `solution/modules/ec2/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
