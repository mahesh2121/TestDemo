# Lab 16: Terraform Resets ECS `desired_count` and Rolls Back CI/CD Deployments

## Real-World Production Scenario
An ECS Service module hardcodes `desired_count = 2` and `task_definition = aws_ecs_task_definition.app.arn`.
In production:
1. Application Auto Scaling scales the service up to `12` tasks during peak traffic.
2. GitHub Actions deploys a new container image (`task_definition` revision `:42`).
When an infra engineer runs `terraform apply`, Terraform **scales the service back down to 2 tasks** (causing an immediate traffic outage) and **rolls the app back to revision `:1`**!

## Impact in Production
- Sudden capacity collapse during peak load and unintended application rollbacks.
