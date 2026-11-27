# Solution: `lifecycle { ignore_changes = [desired_count, task_definition] }`

## Production-Safe Solution (Implemented in `solution/`)
Tell Terraform to manage the initial ECS service configuration while ignoring runtime mutations owned by Auto Scaling (`desired_count`) and CI/CD (`task_definition`).
