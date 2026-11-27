# Solution: Pin AMI IDs or Ignore AMI Changes on Stateful EC2 Instances

## Root Cause
`most_recent = true` makes the AMI ID non-deterministic over time. Changing `ami` on `aws_instance` is ForceNew.

## Production-Safe Solution (Implemented in `solution/`)
1. Accept an explicit pinned `ami_id` variable (recommended for immutable infrastructure & controlled rollouts), OR
2. If using `data.aws_ami` for initial provisioning, add `lifecycle { ignore_changes = [ami] }` on `aws_instance` so routine tag/SG updates never trigger an unplanned instance replacement.
