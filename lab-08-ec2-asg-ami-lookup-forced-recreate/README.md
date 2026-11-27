# Lab 08: `data.aws_ami` with `most_recent = true` Unexpectedly Replaces Production EC2 Instances

## Real-World Production Scenario
An EC2 module uses `data "aws_ami" "al2023"` with `most_recent = true`.
Two weeks later, an engineer adds a single tag to the EC2 instance and runs `terraform apply`.
Because AWS published a new Amazon Linux 2023 AMI overnight, `data.aws_ami.al2023.id` changed! Terraform **destroys and recreates the running production EC2 instance** during business hours just to add a tag.

## Impact in Production
- Unexpected downtime and loss of local instance state/ephemeral data.
