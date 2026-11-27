# Solution: `name_prefix` + `lifecycle { create_before_destroy = true }`

## Production-Safe Solution (Implemented in `solution/`)
1. Replace static `name` with `name_prefix` (max 6 chars in AWS ELBv2!).
2. Add `lifecycle { create_before_destroy = true }`.
Terraform creates the new target group, updates the listener rule to point to it, and then cleanly destroys the old target group with zero downtime.
