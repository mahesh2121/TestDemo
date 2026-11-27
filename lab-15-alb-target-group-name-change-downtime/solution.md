# Solution: `name_prefix` + `lifecycle { create_before_destroy = true }`

## Production-Safe Solution (Implemented in `solution/`)
1. Replace static `name` with `name_prefix` (max 6 chars in AWS ELBv2!).
2. Add `lifecycle { create_before_destroy = true }`.
Terraform creates the new target group, updates the listener rule to point to it, and then cleanly destroys the old target group with zero downtime.

## Full Solution Module Reference
- `solution/modules/target_group/main.tf` — Production-safe module resource implementation
- `solution/modules/target_group/variables.tf` — Module input variables
- `solution/modules/target_group/outputs.tf` — Module outputs
- `solution/modules/target_group/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
