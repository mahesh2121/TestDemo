# Solution: `lifecycle { ignore_changes = [desired_count, task_definition] }`

## Production-Safe Solution (Implemented in `solution/`)
Tell Terraform to manage the initial ECS service configuration while ignoring runtime mutations owned by Auto Scaling (`desired_count`) and CI/CD (`task_definition`).

## Full Solution Module Reference
- `solution/modules/ecs_service/main.tf` — Production-safe module resource implementation
- `solution/modules/ecs_service/variables.tf` — Module input variables
- `solution/modules/ecs_service/outputs.tf` — Module outputs
- `solution/modules/ecs_service/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
